from pathlib import Path
from tempfile import TemporaryDirectory
import json
import unittest

from pypdf import PdfReader, PdfWriter
from pypdf.generic import NameObject, TextStringObject
from docassemble.ApplicationForNameChange.fee_waiver import official_fee_values, EXPENSES
from docassemble.ApplicationForNameChange.pdf_layout import repair_application

ROOT = Path(__file__).resolve().parents[1]
T = ROOT / 'docassemble/ApplicationForNameChange/data/templates'


def context():
    data = dict(district_court_county='Ramsey', judicial_district='Second', docket_number='',
                packet_caption='Robin Original', applicant_name='Robin Original',
                address='123 Example Street', city_state_zip='St. Paul, MN 55101', phone='6125550100', email='robin@example.com',
                fee_legal_services=False, fee_public_assistance='none', fee_financial_details=True,
                fee_full_details=True, fee_household_size=1, fee_household_people=[],
                fee_income_types={'job':True}, fee_income_sources='', fee_income_is_average=False,
                fee_monthly_income=3000, not_married=True, fee_yearly_income=36000,
                fee_poverty_threshold=19950, fee_below_poverty_guideline=False,
                fee_property=[], fee_other_reasons='Medical emergency', fee_debt=1000,
                fee_cash=5, fee_accounts=10, fee_expense_other_description='')
    data.update({'fee_expense_'+name:0 for name in EXPENSES})
    data['fee_expense_housing'] = 2000
    return data


def render(data, path, signature=''):
    values = official_fee_values(data)
    extra = values.pop('_continuations')
    writer = PdfWriter();writer.clone_document_from_reader(PdfReader(T/'FEE102.pdf'))
    values['fee_signature_text'] = signature
    for page in writer.pages:
        for ref in page.get('/Annots',[]):
            field = ref.get_object()
            if '/T' not in field:
                continue
            name = str(field['/T']);value = values[name]
            if field['/FT'] == '/Tx':
                field[NameObject('/V')] = TextStringObject(str(value))
            elif field['/FT'] == '/Btn':
                field[NameObject('/V')] = field[NameObject('/AS')] = NameObject('/Yes' if value else '/Off')
    source = path.with_suffix('.source.pdf');writer.write(source)
    repair_application(source,path,form_code='FEE102',form_title='Affidavit to Request Fee Waiver',county=data['district_court_county'],applicant=data['applicant_name'],docket_number=data['docket_number'],extra_entries=extra)
    return PdfReader(path)


class OfficialFee102(unittest.TestCase):
    def test_original_six_pages_and_every_court_word_are_preserved(self):
        original = PdfReader(ROOT/'reference/court-originals/FEE102.pdf')
        template = PdfReader(T/'FEE102.pdf')
        self.assertEqual(len(template.pages),6)
        for old,new in zip(original.pages,template.pages):
            self.assertEqual(old.get_contents().get_data(),new.get_contents().get_data())
            self.assertEqual(old.mediabox,new.mediabox)
        fields = template.get_fields()
        self.assertEqual(set(fields),set(json.loads((T/'FEE102-fields.json').read_text())))
        self.assertTrue(all(field.get('/TU') for field in fields.values()))
        self.assertEqual(template.pages[5].indirect_reference, next(ref.get_object()['/P'].indirect_reference for ref in template.pages[5]['/Annots'] if ref.get_object()['/FT']=='/Sig'))

    def test_skip_routes_clear_stale_financial_answers(self):
        data=context();values=official_fee_values(data)
        self.assertEqual(values['other_reasons'],'Medical emergency')
        data.update(fee_legal_services=True,fee_financial_details=False,fee_full_details=False,fee_lawyer_name='Counsel Example',fee_lawyer_program='Legal Aid')
        values=official_fee_values(data)
        self.assertTrue(values['legal_services']);self.assertEqual(values['lawyer_name'],'Counsel Example')
        self.assertEqual(values['yearly_income'],'');self.assertEqual(values['other_reasons'],'')
        self.assertFalse(values['income_job']);self.assertFalse(values['not_married'])
        data.update(fee_legal_services=False,fee_public_assistance='listed',fee_benefits={'SNAP':True})
        values=official_fee_values(data)
        self.assertTrue(values['benefit_3']);self.assertTrue(values['listed_assistance'])
        self.assertEqual(values['expense_housing'],'');self.assertEqual(values['household_size'],'')

    def test_structured_rows_income_expenses_and_equity_map_to_official_fields(self):
        data=context();data.update(fee_household_size=2,fee_household_people=[dict(full_name='Jamie Partner',age=28,relationship='partner',monthly_take_home=500,income_source='Part-time job')],fee_property=[dict(kind='vehicle',description='2015 Example Car',estimated_value=5000,amount_owed=2000)],fee_income_types={'job':True,'other':True},fee_income_sources='Rental income',fee_income_is_average=True)
        values=official_fee_values(data)
        self.assertEqual(values['household_1_name'],'Jamie Partner');self.assertEqual(values['household_1_age'],'28')
        self.assertEqual(values['other_income_1_amount'],'500.00');self.assertTrue(values['has_other_income'])
        self.assertEqual(values['monthly_average'],'3000.00');self.assertEqual(values['monthly_total'],'')
        self.assertTrue(values['income_job']);self.assertTrue(values['income_other'])
        self.assertEqual(values['vehicle_1_equity'],'3000.00');self.assertEqual(values['expense_housing'],'2000.00')

    def test_equality_does_not_make_a_false_more_than_declaration(self):
        data=context();data['fee_yearly_income']=19950
        values=official_fee_values(data)
        self.assertFalse(values['below_poverty']);self.assertFalse(values['above_poverty'])
        self.assertIn('[P9]',values['yearly_income'])
        self.assertIn('exactly 125%',values['_continuations'][0][3])

    def test_marital_boxes_and_spouse_income_do_not_reuse_hidden_answers(self):
        data=context();data.update(not_married=False,fee_separated=True,fee_getting_divorce=True,
                                   fee_spouse_income_known=False,fee_spouse_income_unknown_reason='Separate finances',
                                   fee_spouse_monthly_income=900,fee_spouse_income_sources='Old source')
        values=official_fee_values(data)
        self.assertTrue(values['married']);self.assertTrue(values['separated']);self.assertTrue(values['getting_divorce'])
        self.assertFalse(values['not_married']);self.assertEqual(values['spouse_income'],'')
        self.assertEqual(values['spouse_income_unknown'],'Separate finances')
        data.update(fee_spouse_income_known=True,fee_spouse_monthly_income=500,fee_spouse_income_sources='Wages')
        values=official_fee_values(data)
        self.assertEqual(values['spouse_income'],'500.00');self.assertEqual(values['spouse_income_sources'],'Wages')
        self.assertEqual(values['spouse_income_unknown'],'')

    def test_household_property_and_long_text_overflow_remain_complete_and_private(self):
        data=context();data.update(fee_household_size=10,fee_household_people=[dict(full_name=f'Household member {i}',age=20+i,relationship='partner',monthly_take_home=100+i,income_source='Job') for i in range(9)],fee_other_reasons='START ' + 'Unusual medical expense. '*300+' END',fee_property=[dict(kind='vehicle',description=f'Vehicle {i}',estimated_value=5000,amount_owed=1000) for i in range(4)])
        with TemporaryDirectory() as folder:
            reader=render(data,Path(folder)/'fee.pdf')
            text='\n'.join(page.extract_text() for page in reader.pages[6:])
            self.assertGreater(len(reader.pages),6)
            for term in ['Household member 8','Vehicle 3','START','END','CONFIDENTIAL','Court file number:','FEE102 supplement']:
                self.assertIn(term,text)
            self.assertNotIn('NAM102 supplement',text)

    def test_unicode_typed_signature_and_editable_canonical_fields(self):
        data=context();data['applicant_name']='美咲 Dvořák';data['packet_caption']=data['applicant_name']
        with TemporaryDirectory() as folder:
            reader=render(data,Path(folder)/'fee.pdf',signature='/s/ 美咲 Dvořák')
            fields=reader.get_fields()
            self.assertEqual(fields['applicant_name']['/V'],data['applicant_name'])
            self.assertEqual(fields['fee_signature_text']['/V'],'/s/ 美咲 Dvořák')
            self.assertNotIn('fee_drawn_signature',fields)
            self.assertEqual(fields['income_job']['/V'],'/Yes')
            self.assertEqual(fields['income_other']['/V'],'/Off')
            self.assertFalse(reader.trailer['/Root']['/AcroForm']['/NeedAppearances'].value)


if __name__=='__main__':unittest.main()
