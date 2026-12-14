from pathlib import Path
from types import SimpleNamespace as NS
from tempfile import TemporaryDirectory
import unittest
from docxtpl import DocxTemplate
from docx import Document
ROOT=Path(__file__).resolve().parents[1]
T=ROOT/'docassemble/ApplicationForNameChange/data/templates'
class Person:
 def __init__(self,name):
  self.name=NS(full=lambda:name)
  self.birthdate=NS(format=lambda:'January 2, 1970')
  self.address=NS(address='123 Example Street',county='Ramsey',line_two=lambda:'St. Paul, MN 55101',on_one_line=lambda:'123 Example Street, St. Paul, MN 55101')
  self.phone_number='6125550100';self.email='robin@example.com'
  self.release_other_names='Old Alias';self.release_sex='Female';self.release_race='White'
def context():
 return dict(hennepin_packet=False,order_people=[dict(caption='Robin Original; Jamie Spouse',requested_caption='Robin Newname; Jamie Newname',primary=True,spouse=True,children='')],users=[Person('Robin Original')],district_court_county='Ramsey',judicial_district='Second',docket_number='',packet_caption='Robin Original; Jamie Spouse',packet_requested_caption='Robin Newname; Jamie Newname',request_for_applicant_name_change=True,applicant_requested_name='Robin Newname',request_for_applicant_name_change_on_birth_record=False,birth_requested_name='',request_sex_change_on_birth_record=False,replacement_birth_record=False,omit_former_name=False,omit_former_sex=False,spouse_included=True,spouse_requested_name='Jamie Newname',listed_spouse_summary='Jamie Spouse; February 3, 1972',listed_children_summary='None',included_children=[],included_children_names='',children_requested_names='',children_requested_summary='',has_felony=False,felony_summary='',land_summary='None',users1_other_statements='',release_people=[Person('Robin Original'),Person('Jamie Spouse')],felony_notice_data=[dict(current_name='Robin Original',requested_name='Robin Newname',kind='other_state',authority='Dane County, Wisconsin')],court_administrator_address='15 West Kellogg Boulevard',court_administrator_city_state_zip='St. Paul, MN 55102',inmate_name_change_reason='Match my identity',nonapplicant_parent_name='Other Parent',parent_last_location='Last known city',parent_last_employment='Unknown',parent_relatives='Relative at sample address',parent_search_efforts='Called the relative; no current address found',fee_legal_services=False,fee_public_assistance='none',fee_financial_details=True,fee_full_details=True,fee_household_size=1,fee_household_members='None',fee_income_sources='Job',fee_monthly_income=3000,fee_income_is_average=False,not_married=True,fee_other_household_income='None',fee_yearly_income=36000,fee_below_poverty_guideline=False,fee_expenses='Rent $2000; all other categories $0',fee_debt=1000,fee_cash=5,fee_accounts=10,fee_assets='Vehicle: none; home: none; other property: none',fee_other_reasons='Medical emergency',request_fee_waiver=True,users1_divorced_seeking_change_to_legal_name_on_birth_certificate=False,users1_inmate_in_correctional_facility_and_submitting_inmate_aff=False,parental_notice_needed=False)
def render(name,c):
 d=DocxTemplate(T/name)
 # Reject undeclared dependencies instead of allowing missing labels to render blank.
 from jinja2 import Environment,StrictUndefined
 with TemporaryDirectory() as tmp:
  d.render(c,jinja_env=Environment(undefined=StrictUndefined),autoescape=True)
  out=Path(tmp)/name;d.save(out);doc=Document(out)
  text='\n'.join(p.text for p in doc.paragraphs)
  text+='\n'+'\n'.join(c.text for t in doc.tables for row in t.rows for c in row.cells)
  return text,doc
class PacketTemplates(unittest.TestCase):
 def test_next_steps_follow_actions_and_hide_unneeded_notice(self):
  c=context();c.update(spouse_included=False,request_fee_waiver=False)
  text,doc=render('Application_for_name_change_next_steps.docx',c)
  headings=[p.text for p in doc.paragraphs if p.style.name=='Heading 1']
  self.assertEqual(headings,['1. Check and sign your forms','2. File your request','3. Get ready for your hearing','4. After the judge approves your request','5. Find forms and help'])
  self.assertIn('Prepared for Robin Original in Ramsey County',text)
  self.assertNotIn('included spouse must sign',text)
  self.assertNotIn('minor signature line',text)
  self.assertNotIn('Affidavit to Request Fee Waiver',text)
  self.assertTrue(any(p.style.name=='List Bullet' for p in doc.paragraphs))
  self.assertEqual(text.count('Minnesota Name Change\nNext Steps'),1)
  for section in doc.sections:
   self.assertFalse(section.footer._element.xpath('.//w:fldSimple | .//w:instrText'))
   self.assertFalse(any(p.text.strip() for p in section.footer.paragraphs))
 def test_next_steps_print_urls_and_number_conditional_notice(self):
  c=context();c.update(hennepin_packet=True,has_felony=True)
  text,doc=render('Application_for_name_change_next_steps.docx',c)
  headings=[p.text for p in doc.paragraphs if p.style.name=='Heading 1']
  self.assertEqual([h.split('.')[0] for h in headings],['1','2','3','4','5','6'])
  self.assertIn('3. Give the required notice',headings)
  self.assertIn('court’s separate document, Instructions - Name Change Applicants',text)
  for link in doc.element.xpath('.//w:hyperlink'):
   url=doc.part.rels[link.get('{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id')].target_ref
   visible=''.join(link.xpath('.//w:t/text()'))
   self.assertIn('('+url+')',visible)
 def test_unknown_parent_address_does_not_direct_delivery_to_known_address(self):
  c=context();c.update(parental_notice_needed=True,parent_address_known=False,parent_service_method_active='personal_service')
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('wait for an order before arranging publication',text)
  self.assertNotIn('Personal service means delivery by hand',text)
  self.assertNotIn('Children’s other parent: Fill in',text)
 def test_divorce_exception_does_not_ask_for_missing_release(self):
  c=context();c.update(release_people=[],users1_divorced_seeking_change_to_legal_name_on_birth_certificate=True)
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('File certified copies of your birth certificate',text)
  self.assertNotIn('Check or sign one Criminal History Check Release',text)
 def test_hennepin_guide_and_local_mail_deadline_are_county_specific(self):
  for county in ['Hennepin','Ramsey']:
   with self.subTest(county=county):
    c=context();c.update(district_court_county=county,hennepin_packet=county=='Hennepin',parental_notice_needed=True,parent_address_known=True,parent_service_method_active='certified_mail',included_children=[Person('Avery Child')],parents_nonapplicant_unknown=False)
    text,_=render('Application_for_name_change_next_steps.docx',c)
    self.assertEqual('February 2026' in text,county=='Hennepin')
    self.assertEqual('14 days' in text,county=='Hennepin')
    self.assertIn('mailing affidavit',text)
 def test_signatures_are_personal_and_previews_are_unsigned(self):
  c=context()
  for person in c['release_people']:
   person.packet_signature_output='/s/ '+person.name.full()
  c['users'][0].packet_signature_output='/s/ Robin Original'
  c['users'][0].packet_signed_date='December 1, 2026'
  c['users'][0].packet_signed_place='Ramsey County, Minnesota'
  for name in ['criminal_history_releases.docx','inmate_name_change_affidavit.docx']:
   c['i']='final'
   text,_=render(name,c)
   self.assertIn('/s/ Robin Original',text)
   if name=='criminal_history_releases.docx':self.assertIn('/s/ Jamie Spouse',text)
   else:self.assertNotIn('/s/ Jamie Spouse',text)
   c['i']='preview'
   text,_=render(name,c)
   self.assertNotIn('/s/',text)
   self.assertNotIn('December 1, 2026',text)
  for name in ['proposed_name_change_order.docx','parental_personal_service.docx','parental_publication_request.docx','felony_name_change_notices.docx']:
   c['i']='final'
   text,_=render(name,c)
   self.assertNotIn('/s/',text)

 def test_printable_instructions_use_full_titles_without_form_codes(self):
  import re
  c=context();c.update(hennepin_packet=True,has_felony=True,parental_notice_needed=True,parent_address_known=False,parent_service_method_active='personal_service',users1_inmate_in_correctional_facility_and_submitting_inmate_aff=True)
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertFalse(re.search(r'\b(?:NAM|FEE|SOP)\d{3}\b',text))
  for title in ['Application for Name Change','Proposed Order Granting Name Change','Criminal History Check Release','Name Change Notice for Person with a Felony Conviction','Inmate Affidavit for Name Change','Affidavit in Support of Order for Publication and Order for Publication','Notice to Persons Who Have Had Their Name Changed']:
   self.assertIn(title,text)
 def test_certified_mail_checklist_does_not_instruct_personal_service(self):
  c=context();c.update(hennepin_packet=True,parental_notice_needed=True,parent_address_known=True,parent_service_method_active='certified_mail',included_children=[Person('Avery Child')],included_children_names='Avery Child',parents_nonapplicant_unknown=False)
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('14 days',text);self.assertIn('February 2026',text)
  self.assertIn('minor signature line on page 6 of the application',text)
  self.assertNotIn('included minor signature sheet',text)
  self.assertIn('mailing affidavit',text);self.assertNotIn('Personal service means delivery by hand',text)
  self.assertIn('court parentage/adoption order',text)
 def test_service_proof_follows_method_and_does_not_assume_mailing_affidavit(self):
  c=context();c.update(hennepin_packet=False,has_felony=False,parental_notice_needed=True,parent_address_known=True,parent_service_method_active='certified_mail')
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('return receipt card and a copy of the hearing letter',text)
  self.assertIn('whether you must also file an affidavit',text)
  self.assertNotIn('You must get a separate form',text)
  self.assertNotIn('14 days',text)
  self.assertNotIn('Affidavit of Service - Combined',text)
  c['parent_service_method_active']='personal_service'
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('Instructions for Affidavit of Personal Service',text)
  self.assertIn('Bring the completed affidavit to the hearing',text)
  c['parent_address_known']=False
  text,_=render('Application_for_name_change_next_steps.docx',c)
  self.assertIn('bring the signed affidavit to court',text)
 def test_felony_combined_proof_and_extra_recipient_are_conditional(self):
  c=context();c.update(has_felony=True)
  for kind in ('minnesota','other_state','federal'):
   c['felony_notice_data']=[dict(current_name='Robin Original',requested_name='Robin Newname',kind=kind,authority='Example prosecutor')]
   text,_=render('Application_for_name_change_next_steps.docx',c)
   self.assertIn('A blank Affidavit of Service - Combined is included',text)
   self.assertIn('Make a separate copy for each recipient',text)
   self.assertIn('which delivery method is allowed',text)
   self.assertIn('Leave delivery facts and the signature blank until service happens',text)
   self.assertEqual('1400 Bremer Tower' in text,kind!='minnesota')
 def test_official_combined_form_is_blank_and_not_a_completed_filing(self):
  import ast,hashlib,yaml
  from pypdf import PdfReader
  q=ROOT/'docassemble/ApplicationForNameChange/data/questions'
  blocks=list(yaml.safe_load_all((q/'Application_for_name_change.yml').read_text(encoding='utf-8')))
  flow=next(b['code'] for b in blocks if b and b.get('mandatory'))
  assignment=next(n for n in ast.parse(flow).body if isinstance(n,ast.Assign) and ast.unparse(n.targets[0])=='Felony_service_affidavit.enabled')
  for felony in (True,False):
   from types import SimpleNamespace
   obj=SimpleNamespace(enabled=None)
   exec(compile(ast.Module(body=[assignment],type_ignores=[]),'<packet enable>','exec'),dict(Felony_service_affidavit=obj,has_felony=felony))
   self.assertEqual(obj.enabled,felony)
  objects={key:value for b in blocks if b for item in b.get('objects',[]) for key,value in item.items()}
  self.assertIn('Felony_service_affidavit',objects['al_user_bundle'])
  self.assertNotIn('Felony_service_affidavit',objects['al_court_bundle'])
  pdf=ROOT/'docassemble/ApplicationForNameChange/data/static/SOP105.pdf'
  self.assertEqual(hashlib.sha256(pdf.read_bytes()).digest(),hashlib.sha256((ROOT/'reference/court-originals/SOP105.pdf').read_bytes()).digest())
  r=PdfReader(pdf)
  self.assertEqual(len(r.pages),1)
  self.assertIn('first class mail',r.pages[0].extract_text())
 def test_core_release_and_order(self):
  c=context();text,_=render('criminal_history_releases.docx',c)
  self.assertEqual(text.count('Criminal History Check Release'),2)
  self.assertIn('Robin Original',text);self.assertIn('Jamie Spouse',text)
  text,_=render('proposed_name_change_order.docx',c)
  before,after=text.split('IT IS ORDERED that:',1)
  self.assertIn('Robin Newname',before);self.assertNotIn('Robin Newname',after)
  self.assertNotIn('Jamie Newname',after)
  self.assertIn('Judge of District Court',after)
 def test_all_conditional_forms_have_resolvable_labels(self):
  c=context()
  for name in ['felony_name_change_notices.docx','inmate_name_change_affidavit.docx','parental_hearing_notice.docx','parental_personal_service.docx','parental_publication_request.docx','Application_for_name_change_next_steps.docx']:
   with self.subTest(name=name):
    text,_=render(name,c);self.assertNotIn('{{',text)
 def test_hennepin_separate_orders(self):
  c=context();c['order_people']=[dict(caption='Robin Original',requested_caption='Robin Newname',primary=True,spouse=False,children=''),dict(caption='Jamie Spouse',requested_caption='Jamie Newname',primary=False,spouse=True,children='')]
  text,_=render('proposed_name_change_order.docx',c)
  self.assertEqual(text.count('IT IS ORDERED that:'),2)
  self.assertEqual(text.count('1. The application is made in good faith'),2)
  self.assertEqual(text.count('5. Name(s) of minor children'),2)
  self.assertEqual(text.count('6. This applicant requests:'),2)
  self.assertEqual(text.count('9. Other:'),2)
  self.assertIn('Robin Newname',text);self.assertIn('Jamie Newname',text)
 def test_parent_service_title_is_separate_from_children(self):
  c=context();c.update(included_children_names='Avery Original; Casey Original',children_requested_names='Avery Newname; Casey Newname')
  _,doc=render('parental_personal_service.docx',c)
  self.assertTrue(any(p.text == 'Affidavit of Personal Service' for p in doc.paragraphs))
  self.assertTrue(any(p.text == 'Avery Original; Casey Original' for p in doc.paragraphs))
 def test_source_judicial_order_section_is_unmodified(self):
  original=Document(ROOT/'reference/court-originals/NAM107.docx')
  labeled=Document(T/'proposed_name_change_order.docx')
  start=next(i for i,p in enumerate(original.paragraphs) if 'IT IS ORDERED' in p.text)
  self.assertEqual([p._p.xml for p in original.paragraphs[start:]],[p._p.xml for p in labeled.paragraphs[start+1:start+1+len(original.paragraphs)-start]])
if __name__=='__main__':unittest.main()
