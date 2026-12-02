"""Add fillable answer fields to the official FEE102; never redraw court pages."""
from pathlib import Path
import json
from pypdf import PdfReader, PdfWriter
from pypdf.generic import (ArrayObject, BooleanObject, DictionaryObject, FloatObject,
                           NameObject, NumberObject, TextStringObject)
from docassemble.ApplicationForNameChange.pdf_layout import checkbox_appearance
from docassemble.ApplicationForNameChange.fee_waiver import BENEFITS

ROOT = Path(__file__).resolve().parents[1]
TEMPLATES = ROOT / 'docassemble/ApplicationForNameChange/data/templates'
specs = {}


def field(name, page, x, top, width, height=15, label=None, kind='text'):
    specs[name] = dict(page=page, rect=[x, 792-top-height, x+width, 792-top],
                       type=kind, label=label or name.replace('_', ' '))


def box(name, page, x, baseline, label=None):
    field(name, page, x+1, baseline-7.6, 7, 7, label, 'checkbox')


field('district_court_county',1,129,116,158)
field('docket_number',1,405,116,134)
field('judicial_district',1,154,140,133)
field('case_type',1,367,140,172)
field('packet_caption',1,73,172,196,15,'Plaintiff/Petitioner')
box('including_pleadings',1,108,441.96)
box('copy_fees_only',1,108,525.42)
box('legal_services',1,90,553.37)
field('lawyer_name',1,206,578,324)
field('lawyer_program',1,269,601,261)
box('no_assistance',2,90,83.88)
box('receives_assistance',2,90,134.34)
box('listed_assistance',2,126,157.57)
for i,baseline in enumerate([173.76,189.73,205.69,221.71,237.68,268.16,284.12,314.60,330.62]):
    box('benefit_'+str(i),2,144,baseline,'4a. '+BENEFITS[i])
box('other_assistance',2,126,377.04)
field('other_program',2,173,379,357)
field('household_size',2,186,540,119)
for index,(page,top) in enumerate([(2,667),(2,682.15),(2,697.3),(2,712.45),(3,86.5),(3,101.65),(3,116.8)],1):
    for suffix,x,width in [('name',100,218),('age',325,33),('relationship',365,173)]:
        field(f'household_{index}_{suffix}',page,x,top,width,14.5,f'5. Household member {index}: {suffix}')
for name,x,baseline in [('job',108,203.22),('unemployment',216,203.22),('social_security',360,203.22),('child_support',108,227.46),('spousal_support',216,227.46),('trust',360,227.46),('other',108,251.4)]:
    box('income_'+name,3,x,baseline)
field('income_other_details',3,122,255,416,58,'6. Other income details',kind='multiline')
field('monthly_total',3,379,554,115)
box('average_income',3,108,611.82)
field('monthly_average',3,406,600,97)
box('not_married',3,111.72,635.82)
box('married',3,216,682.32)
box('separated',3,288,682.32)
box('getting_divorce',3,360,682.32)
field('spouse_income',4,420,71,110)
field('spouse_income_sources',4,240,93,290)
field('spouse_income_unknown',4,109,168,430,29,kind='multiline')
box('no_other_income',4,90,217.32)
box('has_other_income',4,90,263.75)
for index,top in enumerate([306,321.15,336.3],1):
    for suffix,x,width in [('name',114,173),('amount',303,91),('source',402,136)]:
        field(f'other_income_{index}_{suffix}',4,x,top,width,14.5,f'8. Household income {index}: {suffix}')
field('yearly_income',4,407,391,123)
box('below_poverty',4,90,426.84)
box('above_poverty',4,90,473.28)
field('below_household_size',4,439,415,91)
field('above_household_size',4,447,461,83)
for name,top in [('housing',130),('utilities',152.5),('food',175),('car_payments',197.5),('car_insurance',220),('spousal_support',242.5)]:
    field('expense_'+name,5,225,top,62,label='10. Monthly '+name.replace('_',' '))
for name,top in [('child_support',130),('childcare',152.5),('medical',175),('phone',197.5),('other',220)]:
    field('expense_'+name,5,477,top,62,label='10. Monthly '+name.replace('_',' '))
field('expense_other_description',5,361,242,106,15,'10. Other expense description')
field('debt',5,120,275,95)
field('cash',5,148,375,80)
field('accounts',5,382,375,98)
for index,top in [(1,474),(2,515)]:
    field(f'vehicle_{index}_description',5,183,top,230,label=f'13. Vehicle {index}: year and make')
    field(f'vehicle_{index}_equity',5,437,top,93,label=f'13. Vehicle {index}: equity')
field('home_1_equity',5,435,541,95,label='13. Home equity')
field('real_estate_1_equity',5,435,567.5,95,label='13. Other real-estate equity')
for index,top in enumerate([616.5,639,661.5],1):
    field(f'personal_{index}_description',5,109,top,214,label=f'13. Personal property {index}: description')
    field(f'personal_{index}_equity',5,435,top,95,label=f'13. Personal property {index}: equity')
field('other_reasons',6,91,122,448,145,'14. Other reasons for requesting a fee waiver',kind='multiline')
field('fee_date',6,104,331,147)
field('fee_signature_text',6,348,329,182,17)
field('fee_drawn_signature',6,348,322,182,24,kind='signature')
field('fee_signed_place',6,232,355,298)
for name,x,top in [('applicant_name',110,379),('address',120,395),('city_state_zip',151,411),('phone',112,427),('email',108,443)]:
    field(name,6,x,top,431-x)


def build():
    writer = PdfWriter()
    writer.clone_document_from_reader(PdfReader(ROOT/'reference/court-originals/FEE102.pdf'))
    font = writer._add_object(DictionaryObject({NameObject('/Type'):NameObject('/Font'),NameObject('/Subtype'):NameObject('/Type1'),NameObject('/BaseFont'):NameObject('/Helvetica')}))
    form = DictionaryObject({NameObject('/Fields'):ArrayObject(),NameObject('/NeedAppearances'):BooleanObject(True),NameObject('/DR'):DictionaryObject({NameObject('/Font'):DictionaryObject({NameObject('/Helv'):font})})})
    writer.root_object[NameObject('/AcroForm')] = writer._add_object(form)
    for name,spec in specs.items():
        page = writer.pages[spec['page']-1]
        kind = {'text':'/Tx','multiline':'/Tx','checkbox':'/Btn','signature':'/Sig'}[spec['type']]
        widget = DictionaryObject({NameObject('/Type'):NameObject('/Annot'),NameObject('/Subtype'):NameObject('/Widget'),NameObject('/FT'):NameObject(kind),NameObject('/T'):TextStringObject(name),NameObject('/TU'):TextStringObject(spec['label']),NameObject('/P'):page.indirect_reference,NameObject('/F'):NumberObject(4),NameObject('/Rect'):ArrayObject([FloatObject(n) for n in spec['rect']])})
        if kind == '/Tx':
            widget[NameObject('/V')] = TextStringObject('')
            widget[NameObject('/DA')] = TextStringObject('/Helv 10 Tf 0 g')
            widget[NameObject('/Ff')] = NumberObject(4096 if spec['type']=='multiline' else 0)
            if spec['type'] == 'multiline':
                widget[NameObject('/NameChangeLineHeight')] = FloatObject(14.5)
        elif kind == '/Btn':
            widget[NameObject('/V')] = widget[NameObject('/AS')] = NameObject('/Off')
            widget[NameObject('/AP')] = DictionaryObject({NameObject('/N'):DictionaryObject({NameObject('/Off'):checkbox_appearance(writer,spec['rect'],False),NameObject('/Yes'):checkbox_appearance(writer,spec['rect'],True)})})
        ref = writer._add_object(widget)
        if '/Annots' not in page:
            page[NameObject('/Annots')] = ArrayObject()
        page['/Annots'].append(ref)
        form['/Fields'].append(ref)
    writer.write(TEMPLATES/'FEE102.pdf')
    (TEMPLATES/'FEE102-fields.json').write_text(json.dumps(specs,indent=2)+'\n',encoding='utf-8')
    lines = ['---','attachment:','  name: Affidavit to Request Fee Waiver','  filename: fee_waiver_affidavit','  variable name: Fee_waiver_affidavit[i]','  pdf template file: FEE102.pdf','  editable: true','  fields:']
    special = {
        'fee_date':"users[0].packet_signed_date if i == 'final' else ''",
        'fee_signature_text':"users[0].packet_signature_output if i == 'final' and isinstance(users[0].packet_signature_output, str) else ''",
        'fee_drawn_signature':"users[0].packet_signature_output if i == 'final' and not isinstance(users[0].packet_signature_output, str) else ''",
        'fee_signed_place':"users[0].packet_signed_place if i == 'final' else ''",
    }
    for name in specs:
        lines.append('  - '+name+': ${ '+special.get(name,"fee_pdf_values['"+name+"']")+' }')
    (ROOT/'docassemble/ApplicationForNameChange/data/questions/fee_waiver_pdf.yml').write_text('\n'.join(lines)+'\n',encoding='utf-8')


if __name__ == '__main__':
    build()
