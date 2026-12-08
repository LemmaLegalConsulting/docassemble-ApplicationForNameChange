from pathlib import Path
import ast
import json
from types import SimpleNamespace
import unittest
import yaml

from pypdf import PdfReader


ROOT = Path(__file__).resolve().parents[1]
T = ROOT / 'docassemble/ApplicationForNameChange/data/templates'
Q = T.parent / 'questions'
EXPENSES = ['housing', 'utilities', 'food', 'car_payments', 'car_insurance', 'spousal_support',
            'child_support', 'childcare', 'medical', 'phone', 'other']


def attachment_answers(data):
    """Evaluate the actual YAML bindings, including its row-capacity guard."""
    state = dict(data)
    state['users'] = [SimpleNamespace(name=SimpleNamespace(full=lambda: data['applicant_name']),
                      address=SimpleNamespace(address=data['address'], line_two=lambda: data['city_state_zip']),
                      phone_number=data['phone'], email=data['email'], packet_signature_output='',
                      packet_signed_date='', packet_signed_place='')]
    for name in ('fee_household_people', 'fee_property'):
        state[name] = [SimpleNamespace(**item) if isinstance(item, dict) else item for item in state.get(name, [])]
    state['i'] = 'final'
    def ask(event):
        raise ValueError(event)
    capacity = next(b['code'] for b in yaml.safe_load_all((Q/'native_documents.yml').read_text(encoding='utf-8'))
                    if b and 'native_fee_capacity_checked = True' in b.get('code', ''))
    state['force_ask'] = ask
    state['reconsider'] = lambda name: exec(capacity, state)
    flow = next(b['code'] for b in yaml.safe_load_all((Q/'Application_for_name_change.yml').read_text(encoding='utf-8'))
                if b and b.get('mandatory'))
    group = next(n for n in ast.walk(ast.parse(flow)) if isinstance(n, ast.If)
                 and ast.unparse(n.test) == 'Fee_waiver_affidavit.enabled')
    exec(compile(ast.fix_missing_locations(ast.Module(body=group.body, type_ignores=[])), '<fee groups>', 'exec'), state)
    attachment = next(b['attachment'] for b in yaml.safe_load_all((Q/'fee_waiver_pdf.yml').read_text(encoding='utf-8')) if b and 'attachment' in b)
    return {name: eval(expression[2:-1].strip(), state) for row in attachment['fields'] for name, expression in row.items()}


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


class OfficialFee102(unittest.TestCase):
    def test_original_six_pages_and_every_court_word_are_preserved(self):
        original = PdfReader(ROOT/'reference/court-originals/FEE102.pdf')
        template = PdfReader(T/'FEE102.pdf')
        self.assertEqual(len(template.pages),6)
        for old,new in zip(original.pages,template.pages):
            self.assertEqual(old.get_contents().get_data(),new.get_contents().get_data())
            self.assertEqual(old.mediabox,new.mediabox)
        fields = template.get_fields()
        self.assertEqual(set(fields),set(json.loads((ROOT/'tests/fixtures/FEE102-fields.json').read_text())))
        source = (Q/'fee_waiver_pdf.yml').read_text(encoding='utf-8')
        attachment = next(b['attachment'] for b in yaml.safe_load_all(source) if b and 'attachment' in b)
        self.assertEqual(set(fields), {name for row in attachment['fields'] for name in row})
        self.assertNotIn('fee_pdf_values', source)
        self.assertFalse((T.parent.parent/'fee_waiver.py').exists())
        self.assertTrue(all(field.get('/TU') for field in fields.values()))
        self.assertEqual(template.pages[5].indirect_reference, next(ref.get_object()['/P'].indirect_reference for ref in template.pages[5]['/Annots'] if ref.get_object()['/FT']=='/Sig'))

    def test_skip_routes_clear_stale_financial_answers(self):
        data=context();values=attachment_answers(data)
        self.assertEqual(values['other_reasons'],'Medical emergency')
        data.update(fee_legal_services=True,fee_financial_details=False,fee_full_details=False,fee_lawyer_name='Counsel Example',fee_lawyer_program='Legal Aid')
        values=attachment_answers(data)
        self.assertTrue(values['legal_services']);self.assertEqual(values['lawyer_name'],'Counsel Example')
        self.assertEqual(values['yearly_income'],'');self.assertEqual(values['other_reasons'],'')
        self.assertFalse(values['income_job']);self.assertFalse(values['not_married'])
        data.update(fee_legal_services=False,fee_public_assistance='listed',fee_benefits={'SNAP':True})
        values=attachment_answers(data)
        self.assertTrue(values['benefit_3']);self.assertTrue(values['listed_assistance'])
        self.assertEqual(values['expense_housing'],'');self.assertEqual(values['household_size'],'')

    def test_structured_rows_income_expenses_and_equity_map_to_official_fields(self):
        data=context();data.update(fee_household_size=2,fee_household_people=[dict(full_name='Jamie Partner',age=28,relationship='partner',monthly_take_home=500,income_source='Part-time job')],fee_property=[dict(kind='vehicle',description='2015 Example Car',estimated_value=5000,amount_owed=2000)],fee_income_types={'job':True,'other':True},fee_income_sources='Rental income',fee_income_is_average=True)
        values=attachment_answers(data)
        self.assertEqual(values['household_1_name'],'Jamie Partner');self.assertEqual(values['household_1_age'],'28')
        self.assertEqual(values['other_income_1_amount'],'500.00');self.assertTrue(values['has_other_income'])
        self.assertEqual(values['monthly_average'],'3000.00');self.assertEqual(values['monthly_total'],'')
        self.assertTrue(values['income_job']);self.assertTrue(values['income_other'])
        self.assertEqual(values['vehicle_1_equity'],'3000.00');self.assertEqual(values['expense_housing'],'2000.00')

    def test_equality_does_not_make_a_false_more_than_declaration(self):
        data=context();data['fee_yearly_income']=19950
        values=attachment_answers(data)
        self.assertFalse(values['below_poverty']);self.assertFalse(values['above_poverty'])
        self.assertEqual(values['yearly_income'], '19950.00')
        self.assertNotIn('_continuations', values)

    def test_hidden_other_expense_description_is_not_requested_or_reused(self):
        data=context(); del data['fee_expense_other_description']
        self.assertEqual(attachment_answers(data)['expense_other_description'], '')
        data.update(fee_expense_other=20,fee_expense_other_description='Required work supplies')
        self.assertEqual(attachment_answers(data)['expense_other_description'], 'Required work supplies')
        data['fee_expense_other']=0
        self.assertEqual(attachment_answers(data)['expense_other_description'], '')

    def test_legal_aid_route_does_not_request_uncollected_financial_answers(self):
        data=context()
        for name in list(data):
            if name.startswith('fee_'): del data[name]
        data.update(fee_legal_services=True,fee_financial_details=False,fee_full_details=False,
                    fee_lawyer_name='Counsel Example',fee_lawyer_program='Legal Aid')
        values=attachment_answers(data)
        self.assertEqual(values['lawyer_name'],'Counsel Example')
        self.assertEqual(values['household_size'],'')
        self.assertFalse(values['listed_assistance'])

    def test_marital_boxes_and_spouse_income_do_not_reuse_hidden_answers(self):
        data=context();data.update(not_married=False,fee_separated=True,fee_getting_divorce=True,
                                   fee_spouse_income_known=False,fee_spouse_income_unknown_reason='Separate finances',
                                   fee_spouse_monthly_income=900,fee_spouse_income_sources='Old source')
        values=attachment_answers(data)
        self.assertTrue(values['married']);self.assertTrue(values['separated']);self.assertTrue(values['getting_divorce'])
        self.assertFalse(values['not_married']);self.assertEqual(values['spouse_income'],'')
        self.assertEqual(values['spouse_income_unknown'],'Separate finances')
        data.update(fee_spouse_income_known=True,fee_spouse_monthly_income=500,fee_spouse_income_sources='Wages')
        values=attachment_answers(data)
        self.assertEqual(values['spouse_income'],'500.00');self.assertEqual(values['spouse_income_sources'],'Wages')
        self.assertEqual(values['spouse_income_unknown'],'')

    def test_excess_rows_are_rejected_instead_of_omitted_or_added_as_pages(self):
        for key, rows in [('fee_household_people', [dict(full_name='Example',age=20,relationship='child',monthly_take_home=0)]*8),
                          ('fee_property', [dict(kind='vehicle',description='Example',estimated_value=1,amount_owed=0)]*3)]:
            data = context(); data[key] = rows
            with self.assertRaises(ValueError):
                attachment_answers(data)


if __name__=='__main__':unittest.main()
