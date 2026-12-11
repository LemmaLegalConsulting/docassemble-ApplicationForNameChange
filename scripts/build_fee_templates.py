from pathlib import Path
import re
from docx import Document
from docx.shared import Pt, Inches
from docx.shared import RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.opc.constants import RELATIONSHIP_TYPE as RT

LINK_LABELS = {
 'https://mncourts.gov/getforms/name-change': 'Court name change forms',
 'https://mncourts.gov/getforms/fee-waiver': 'Court fee-waiver forms',
 'https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information': 'Name Change on LawHelpMN',
 'https://mncourts.gov/getforms/name-change/form-nam101-supp-dist-4-fourth-judicial-district-supplemental-name-change-guide': 'Hennepin court guide',
}

def styles(document):
 document.styles['Normal'].font.name='Arial'
 document.styles['Normal'].font.size=Pt(11)
 document.styles['Normal'].paragraph_format.space_after=Pt(6)
 heading=document.styles['Heading 1']
 heading.font.name='Arial';heading.font.size=Pt(16);heading.font.color.rgb=RGBColor(0,0,0)

def add_text(document,text,heading=False):
 paragraph=document.add_paragraph(style='Heading 1' if heading else None)
 if text.startswith('https://'):
  link=OxmlElement('w:hyperlink');link.set(qn('r:id'),document.part.relate_to(text,RT.HYPERLINK,is_external=True))
  run=OxmlElement('w:r');properties=OxmlElement('w:rPr');style=OxmlElement('w:rStyle');style.set(qn('w:val'),'Hyperlink');properties.append(style);run.append(properties)
  value=OxmlElement('w:t');value.text=text;run.append(value);link.append(run);paragraph._p.append(link)
 else:
  for part in re.split(r'(https://[^ ]+)',text):
   if part.startswith('https://'):
    url=part.rstrip('.')
    link=OxmlElement('w:hyperlink');link.set(qn('r:id'),document.part.relate_to(url,RT.HYPERLINK,is_external=True))
    run=OxmlElement('w:r');value=OxmlElement('w:t');value.text=LINK_LABELS.get(url,url);run.append(value);link.append(run);paragraph._p.append(link)
    if part.endswith('.'):paragraph.add_run('.')
   else:paragraph.add_run(part)
 if text.startswith('After approval,'):
  paragraph.paragraph_format.keep_with_next=True
  paragraph.paragraph_format.space_after=Pt(3)
 return paragraph
p=Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/templates'
# Fresh packet checklist, rather than the old application-only instructions.
d=Document();styles(d)
for section in d.sections:
 section.left_margin=Inches(1);section.right_margin=Inches(1)
for t in [
'Minnesota name change — your next steps',
'For {{ users[0].name.full() }}',
'These forms ask the court to approve your request. The app has not filed them, sent them to anyone, or changed your name. Read every page and correct any mistakes before you sign.',
'1. Review the Application for Name Change. Check any electronic signatures and sign any blank signature lines before filing. Any included spouse must sign. An included child age 14 or older must sign the minor signature line on page 6 of the application.',
'2. Check or sign one Criminal History Check Release for each covered person age 10 or older. The packet includes {{ release_people | length }} release(s). If the binary sex choices do not fit, ask court administration how to complete that field before filing.',
'3. Review each Proposed Order Granting Name Change. Check that the current names, requested names, and requested changes match the Application for Name Change. The portions below IT IS ORDERED and the judge’s signature are for the court. The hearing date and service/no-objection findings are left blank.',
'{%p if hennepin_packet %}',
'Hennepin County: You receive a separate proposed order for each person asking for a change. A proposed order is a document for the judge to review and sign if the request is approved.',
'Read the Fourth Judicial District Supplemental Name Change Guide (February 2026) for Hennepin County: https://mncourts.gov/getforms/name-change/form-nam101-supp-dist-4-fourth-judicial-district-supplemental-name-change-guide.',
"{%p if parent_service_method_active | default('none') == 'certified_mail' %}",
'Tell the other parent about the hearing. After you get the hearing date, fill in the hearing notice. Keep a copy. Send the notice and a copy of the application by certified mail with return receipt requested, at least 14 days before the hearing. Ask the post office for that service.',
'Ask court staff for the proof-of-mailing form, called a mailing affidavit. This app does not prepare it. Fill it out with the actual mailing facts and file it with the court. The Affidavit of Personal Service is for delivery by hand; it does not prove mailing.',
'Bring the certified-mail receipt, a copy of the hearing letter, and any signed return receipt card to the hearing. Ask court staff what to do if the other parent does not sign or receive the mail.',
'{%p endif %}',
'{%p endif %}',
'{%p if included_children %}',
'Bring records establishing your relationship to each included child, such as a certified birth certificate or court parentage/adoption order. Children must attend the hearing; children age 14 or older must sign the application as directed by the court.',
'{%p endif %}',
'4. Read the included Instructions - Name Change Applicants. File in the county where you live. Pay the fee or submit the applicable fee-waiver or exemption documents. Ask court administration how to schedule your hearing.',
'5. Bring two witnesses who know you to the hearing unless the court confirms an exception. Included minors must attend. Obtain certified copies of a signed order after approval.',
'{%p if users1_divorced_seeking_change_to_legal_name_on_birth_certificate %}',
'Divorce exception: File certified copies of your birth certificate and dissolution document. Confirm the exception with court administration. This packet omits the criminal-history release for the verified single-adult exception.',
'{%p endif %}',
'{%p if has_felony %}',
'Felony conviction: Serve the prosecuting authority that obtained each conviction with the Name Change Notice for Person with a Felony Conviction and a copy of the Application for Name Change. The authority has 30 days after service to object. Contact a lawyer if an objection is filed.',
"{%p if felony_notice_data | selectattr('kind', 'in', ['federal', 'other_state']) | list %}",
'Federal or out-of-state conviction: Also serve the Minnesota Attorney General at 1400 Bremer Tower, 445 Minnesota Street, St. Paul, MN 55101.',
'{%p endif %}',
'Proof of felony notice: A blank Affidavit of Service - Combined is included. Make a separate copy for each recipient. Ask court staff which delivery method is allowed and how to label the parties for a name-change case. The form lists personal delivery and first-class mail; it does not decide which method is allowed for your notice. Do not use its first-class-mail statement as proof of certified-mail parental notice.',
'The person who actually serves the papers must complete the form with the real documents, recipient, delivery method, date, and address, then sign it. Leave delivery facts and the signature blank until service happens. File the completed proof with the court as part of the name-change request. The app does not serve papers or certify that notice has occurred.',
'Court administrator mailing address: {{ court_administrator_address }}, {{ court_administrator_city_state_zip }}',
'{%p endif %}',
'{%p if users1_inmate_in_correctional_facility_and_submitting_inmate_aff %}',
'Incarceration: Review and sign the Inmate Affidavit for Name Change only if every statement is true. A repeated name change request during confinement needs legal review.',
'{%p endif %}',
'{%p if parental_notice_needed %}',
"{%p if parent_service_method_active | default('personal_service') == 'personal_service' %}",
'Personal service means delivery by hand. Read the included Instructions for Affidavit of Personal Service for who may deliver the papers; the person must be age 18 or older and meet the court rules. After delivery, that person completes and signs the included Affidavit of Personal Service with the actual date, place, and delivery facts. Bring the completed affidavit to the hearing and file it as the court directs. Do not use this form to prove mailing.',
'{%p endif %}',
"{%p if parent_service_method_active | default('personal_service') == 'certified_mail' and not hennepin_packet %}",
'Certified mail: After the court gives you a hearing date, send the hearing letter and application using the method and timing court staff tell you to use. Bring the return receipt card and a copy of the hearing letter to the hearing as proof of notice. Keep the mailing records. Ask court staff whether you must also file an affidavit or other proof. If an affidavit is required, get the correct form from the court; this app does not prepare a mailing affidavit.',
'{%p endif %}',
'Children’s other parent: Fill in the Notice of Hearing - Minor Name Change after the court schedules the hearing. Attach the application. Use the notice method stated in your court instructions. You are responsible for arranging notice and filing the required proof.',
'{%p if not parent_address_known %}',
'Unknown address: Review the search-effort statements in the Affidavit in Support of Order for Publication and Order for Publication. Its first statement says the application has been filed: file the application before signing that statement, then bring the signed affidavit to court. Ask the judge to permit publication or other notice; wait for an order before arranging publication. The newspaper supplies proof of publication. The publication order fields are left blank for the judge.',
'{%p endif %}',
'{%p endif %}',
'{%p if included_children and parents_nonapplicant_unknown %}',
'No identified other parent: Bring each certified birth certificate and relevant parentage records. You confirmed the four parentage facts for each included child. Outside the districts covered by those instructions, you also confirmed the notice exception with court administration. Do not treat a known person as unknown or omit notice solely because you have sole custody.',
'{%p endif %}',
'{%p if request_fee_waiver %}',
'{%p if users1_inmate_in_correctional_facility_and_submitting_inmate_aff %}',
'Help paying court fees while in a correctional facility: The app includes a blank Inmate’s Affidavit to Request Fee Waiver, rather than a completed financial request. Read its instructions and complete it separately if it fits your situation. Include the account records and permission to release them that the form requires.',
'{%p else %}',
'Help paying court fees: Review the completed Affidavit to Request Fee Waiver. This asks the judge to let you pay less or no court fees. Check the money information, benefits, expenses, and property listed, then sign where directed. Attach proof of benefits or household income as the included instructions require.',
'Keep the financial request separate from your public court forms. It is confidential, meaning it is not available to the public in the same way as your other forms. Follow the included instructions for filing it as a confidential document. The judge decides whether to approve it.',
'{%p endif %}',
'{%p endif %}',
'After approval, follow the Notice to Persons Who Have Had Their Name Changed and the signed order to update records. If you have criminal history, report the approved name change to the BCA within the required 10-day period. File a certified order with each county recorder where there is an interest in land.',
'Resources: https://mncourts.gov/getforms/name-change | https://mncourts.gov/getforms/fee-waiver | https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information'
]:
 add_text(d,t,heading=t == 'Minnesota name change — your next steps')
d.core_properties.title='Minnesota name change — your next steps'
d.save(p/'Application_for_name_change_next_steps.docx')
