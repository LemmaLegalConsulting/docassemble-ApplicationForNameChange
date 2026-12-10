## Client service-form feedback — December 10, 2026

Include the official blank Affidavit of Service - Combined (SOP105, Rev 7/15) only for felony-notice packets, as requested by the client while further court guidance is pending. Use native ALStaticDocument in the user download bundle; exclude the blank form from the ready-to-file court bundle. Keep the official source unchanged and do not prefill delivery facts or signatures. The actual server completes a separate copy for each required recipient after delivery. Ask court staff to confirm permitted service methods and the party labels for a name-change case; the form's first-class-mail option does not establish that mailing is allowed. Federal and out-of-state convictions also require Attorney General notice; retain the address in the official name-change instructions.

For parental notice, keep NAM204/NAM205 for court-confirmed personal service and NAM207 for the supported unknown-address publication-request route. For court-confirmed certified mail outside Hennepin, explain return receipt and hearing-letter proof without inventing a statewide mailing-affidavit requirement; ask whether the court also needs an affidavit. Hennepin's February 2026 14-day certified-mail and affidavit requirements, and its unknown-address search-affidavit referral, remain unchanged. Do not substitute the Combined form's first-class-mail statement for certified-mail parental proof. App instructions use full titles; official form codes remain on the source forms.

Sources checked December 10: [Name Change forms](https://mncourts.gov/getforms/name-change), [Minor Name Change instructions](https://mncourts.gov/_media/migration/courtforms/name-change/nam201.pdf), [Hennepin February 2026 guide](https://mncourts.gov/_media/migration/fourth_district/documents/civil-court/4th-Supplemental-Name-Change-Guide.pdf), and [Combined affidavit](https://mncourts.gov/getforms/family/form-sop105-affidavit-of-service-combined). This supersedes the earlier decision to omit all felony proof-of-service forms; mailing/search automation remains pending.

## Lean package and retained development tools — December 7, 2026

Ship only interview resources and the two namespace files. Keep test stories and build metadata in the repository for Docker/CI, outside both installed and source distributions. Use pyproject.toml as the sole package configuration and preserve the existing 1.0 version. Remove the obsolete runner; the Docker wrapper and GitHub share the maintained runner. Summaries must expose incomplete coverage rather than treating focused runs as full-suite evidence.

Retain active fonts, current Hennepin county rules, archived court originals, template-building tools with current callers, client-review materials and the latest passing raw reports. Prune older generated tests/debug artifacts while keeping sanitized historical results. This cleanup does not change the tested PDF templates or authorize any push/publication.

## Native ALPeopleList and currency replace the final helpers — December 4, 2026

The user clarified that native people objects and the native money datatype should replace the remaining helper modules. Children now own their requested-name attributes. Native object selections hold felony-notice recipients. Do not recreate numbered-answer caches, stable UUID row maps or a Python editing helper. Ask again when a previously selected notice recipient stops applying; do not infer another person from a row position.

Use datatype: currency and its native input constraints for money. Keep exact-cent calculations, normal currency() display and current-year guideline comparison directly in YAML. Move reviewed-document checking into YAML while keeping all temporary PDF reader objects out of saved state. Remove editing.py, signing.py and validation.py; retain only namespace/packaging Python and development tools outside the installed interview package. Preserve the tested document fixes and keep this work local.

## Native YAML replaces suitable remaining helper behavior — December 4, 2026

Move the reviewed Minnesota parent/county route rules into YAML without changing their outcomes. Use native validation code for complete requested names, Mako/currency() for financial review, direct object attributes for saved requested-name parts, and native undefine() for signature resets. Load dated guideline data and compute the current year's threshold in the interview, retaining unknown-year manual confirmation and invalidation after household/year changes.

Keep only custom behavior without a safe built-in replacement in the existing interview: stable matching behind legacy numbered name/notice answers, exact-cent monetary validation and totals, and visible-draft fingerprinting independent of PDF metadata. Preserve the existing form/signature fixes and no-overflow rule. Keep useful development tools out of the installed app and do not push yet.

## Direct fee-waiver bindings and development-only scripts — December 4, 2026

Following the user's request to simplify the Python files and avoid fee_pdf_values, FEE102 fields bind directly to the interview's answers. Remove fee_pdf_data, fee_pdf_values and fee_waiver.py. Keep the fee PDF's native rendering/flattening and existing row-capacity checks. Group household income and property by references to the actual objects; do not create another dictionary of form answers. Maintain the YAML bindings directly rather than regenerating them from a Python mapper.

Keep useful template-building and regression tools in the repository, but exclude them from the installed application. DEVELOPMENT.md records the purpose and replacement considerations for all remaining runtime and development Python files. This cleanup does not change the reviewed parent/child rules or signature safeguards.

## Native documents without overflow — December 4, 2026

The user requested replacement of both custom document classes with native Docassemble behavior, retaining font, final flattening and child DOB corrections. This supersedes earlier custom appearance, continuation-page, and minor-signature-sheet decisions. Both attachments are standard ALDocument PDFs: editable internal drafts, flattened final downloads, fixed 10-point Helvetica-compatible text and X checkbox appearances in the source templates. No application or FEE102 pages are appended. Child DOBs remain MM/DD/YYYY in the five original table cells.

Keep full answers. If names, declarations, financial rows or required signatures exceed the official form's capacity, offer answer correction and court self-help guidance before a final packet. Do not silently truncate facts, omit people/property, shrink to unreadable text, or append pages. One minor age 14 or older signs the existing application line; multiple minor signers require guidance. Unsupported font combinations also stop rather than losing characters. Native rendering uses Liberation Sans for Helvetica-compatible text, and Noto Sans SC when every entered character is covered by that face.

Changes and test artifacts remain local; no GitHub push or published review-site change is authorized in this task.

# Implementation decisions

## Final flattened downloads and consistent answer text - 2026-12-03

The user restored the requirement to flatten completed forms. This supersedes the December 1 instruction to keep completed PDFs editable. Application and official FEE102 final downloads paint the prepared answer and X-mark appearances into page content, then remove all widget annotations and the AcroForm tree. Unsigned review previews remain editable internally; users correct answers in the interview and regenerate/re-sign the final documents. Original court page content, judicial areas, confidentiality handling, and signature-image placement are preserved.

Use embedded Liberation Sans, a Helvetica-compatible font, for added answers, with the existing Unicode fonts as fallback. Cap filled-field text at 10 points, using 9 points only when needed; field height must never enlarge the text. Keep official printed artwork and wording intact. Child birth dates in the application's five narrow table cells use MM/DD/YYYY rather than a continuation reference; longer dates elsewhere may remain written out when they fit.

## Official FEE102 required - 2026-12-01

The user requires the official form. This supersedes every earlier decision to generate a FEE102 Word/content adaptation. Use the official six-page FEE102 PDF, Rev 07/24, retained in `reference/court-originals/FEE102.pdf`. Its revision, six-page structure, and printed content were checked against the PDF currently linked by the court's [FEE102 page](https://mncourts.gov/getforms/fee-waiver/form-fee102-affidavit-to-request-fee-waiver). A direct automated binary re-download was unavailable, so no claim of live-download hash identity is made.

Add answer widgets without rewriting the court page content. Keep all six original pages, the confidentiality labels, form identifiers, instructions, and QR codes. Add measured, numbered confidential continuations when answers or table rows do not fit; include the applicant and court file number. Keep the completed fee affidavit individually downloadable and outside the combined public court bundle. Retain the separate official FEE201 path for inmates.

Map explicit income categories and marital selections to the official checkboxes rather than guessing categories from free text. Carry over legal-aid, benefit, low-income, full-financial, household, expense, and property skip rules and electronic/print signing choices. Preserve the court's strict less-than/more-than wording. Equality or an unresolved unknown-year “not below” comparison must not create a false more-than declaration; leave those comparison boxes blank and explain the remaining completion step on a referenced continuation. The interview still gathers the remaining financial details.

## Client review feedback - 2026-12-01

Status: implemented locally; validation is recorded in TEST_RESULTS.md. The user subsequently withdrew the flattening request and clarified that the application and proposed order must match. This section supersedes earlier decisions to leave all applicant signatures manual and use form codes as secondary labels in app-authored instructions. Final PDFs remain editable.

- Offer each required signer a choice: sign electronically, type `/s/` followed by their name, or leave the signature blank and sign the printed document. Collect only the signer's own signature. Preserve judge, witness, notary, server, and other people's execution areas for the appropriate person; do not reuse the applicant's signature there. Electronic signature collection must be clearly distinguished from a certificate-based digital signature. This implementation signs the application, releases, fee affidavit, and inmate affidavit where applicable. Post-filing notices, publication requests, proofs of service, and judicial execution areas stay blank until their required facts or actors are available.
- Use an X for selected checkboxes in the application. Unselected boxes remain empty. Preserve the official form layout and mutually exclusive selections.
- Do not flatten the PDFs. Keep the application and proposed order based on the same current answers, including names and requested changes. Preserve the official judicial decision and judge-signature section blank. Hennepin retains its separate proposed order for each person. Offer answer corrections in the interview and regenerate the documents; any change to the reviewed application, proposed order, releases, or signing affidavits requires fresh signature choices and consent.
- Keep official form titles, identifiers, and filenames on the court documents. In app-authored questions, help, download descriptions, and printable next steps, reference documents by their full official titles instead of form codes. Do not rewrite the court's original printed instructions or legal declarations merely to remove identifiers.
- Retain the February 2026 Hennepin County supplemental requirements and apply their conditional guidance and separate proposed orders whenever Hennepin is selected. Recalculate after a county edit so the local rules do not persist for a different county or disappear when Hennepin is selected.
- Add an affidavit of service for the mailing route when the client supplies the approved template/form. This item is blocked only on that template. Do not substitute the personal-service affidavit for proof of mailing. Preserve the current separate-paperwork guidance until implementation; ask for actual mailing facts rather than asserting that planned service has occurred.

Implementation checks: exercise all three signature choices, applicable additional signers, post-signing answer edits, X marks and editable output for individual and bundled downloads, Unicode/continuation appearance, full-title instruction references, and county changes into and out of Hennepin. Court form identifiers must remain intact. The mailing-affidavit implementation awaits the template.

Sources checked for form titles and electronic-signature implementation: [Minnesota name change forms](https://mncourts.gov/getforms/name-change), [fee-waiver forms](https://mncourts.gov/getforms/fee-waiver), [Minnesota General Rule of Practice 14](https://www.revisor.mn.gov/court_rules/rule/GP-14/), and [Docassemble document signatures](https://docassemble.org/docs/documents.html). The electronic-signing choice is based on the client’s confirmed requirement; it does not certify court acceptance for every filing method.

## Self-guided use and current scope — 2026-11-30

The user selected the current supported parent/child scope, separate court-specified mailing/search paperwork, and focused refinements to the existing fee-waiver process. Additional applicant categories and automated county affidavits remain separate work after court confirmation. Do not turn unsupported automation into a statement that a person cannot apply.

Write the interview for people using it on their own, without legal training. Explain each unfamiliar term where it is needed and describe what the user should do next. Use court form numbers only as secondary labels to help users match a document. Keep court declarations and legal conditions intact. Explain what the app fills in, what must be completed separately, and what users must file, deliver, sign, or bring to court. Give correction links and a concrete help route when the app cannot prepare a request.

The current changes explain parent records, delivery by hand and certified mail, separate proof of mailing, public assistance, income before deductions, take-home income, equity, and private financial filing. Printable next steps retain these instructions. No eligibility conditions, financial calculations, or official court declarations were changed.

Sources checked November 30: [Minnesota name change information](https://mncourts.gov/help-topics/name-change), [Hennepin supplemental guide](https://mncourts.gov/getforms/name-change/form-nam101-supp-dist-4-fourth-judicial-district-supplemental-name-change-guide), and [court fee-waiver forms](https://mncourts.gov/getforms/fee-waiver).

## Working conventions — 2026-10-04

- **Prioritize implementation over estimating remaining agent time.** Quinten wants most human hours reserved for feedback and iteration. Keep unresolved choices visible, but make ordinary development decisions without repeatedly seeking confirmation.
- **Use focused commits.** Separate template repair, interview behavior, document content, and infrastructure where they can be reviewed and tested independently. The initial setup commit established the repositories, validator, and review baseline; subsequent commits should have narrower subjects.
- **Use the Assembly Line style guide as the default.** Favor sentence case, short active instructions, related fields grouped into small screens, conditional follow-ups, and useful offramps. Treat lint output as review evidence, not authority to change substantive legal language.
- **Preserve proven interfaces.** Keep unique PDF field names and their suffixes. Preserve legitimate radio groups and repeated appearances of the same field; repair only incorrect links or mappings.
- **Separate evidence levels.** Static checks, synthetic template renders, browser walkthroughs, and client content approval answer different questions. Do not call any one of them production acceptance.

## References consulted

- [Assembly Line style guide](https://assemblyline.suffolklitlab.org/docs/style_guide/): local `~/AssemblyLine-docs/docs/style_guide/`, including readability, formatting, field organization, input validation, and exit screens.
- `~/all_interviews/repos/docassemble-PetitionToChangeNameOfAdult/.../petition_to_change_name_of_adult.yml`: mandatory controller, explicit branching, review actions, and preview/download patterns. Existing legacy style in this reference is not copied wholesale.
- `~/all_interviews/repos/docassemble-CLAGuardianship/.../caregiver_authorization_affidavit.yml`: person collection and caregiver-related questions. Massachusetts legal rules are not carried over.
- `~/docassemble-ALDashboard`: field-name contract, deterministic DOCX run edits and syntax checks, and accessible field labels.

## Initial template decisions

Preserve wet signatures, initials, execution dates, and witness/notary attestations for completion when signing. Add automation labels for information gathered by the interview. The PDFs' original unfilled page rasters were compared before/after field edits; they matched. The Name Change child-2 surname needed its own field because the original erroneously shared child 3's value. The shared foreclosure owner field is intentional and retained.

## Restore the LawHelpMN asset

Reuse the same `MNfavicon-96x96.png` already supplied in Amanda’s Health Care Directive package. Both interviews referenced that exact filename but omitted it. This restores the existing intended branding without introducing a new logo or changing the interview’s theme.

## Consistent help links — 2026-10-04

Use the verified matching LawHelpMN resource, [Name Change - Minnesota Court Forms and Information](https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information), in publishing metadata, the introduction, the download screen, and printable next steps. Keep direct court/statutory sources for form requirements. Name Change’s matching resource is a court-forms directory, not an Education for Justice fact sheet. No claim of LHI feature parity is made.

## Repair conditional gathering and output

Ask about marriage and minor children before gathering people. Gather actual children instead of unconditionally requesting five birthdates. List a spouse even when not applying, as the printed form requires, but collect signature/contact details only for an included spouse. Derive the mutually exclusive criminal-history checkboxes from one answer. Split felony rows and requested child names into smaller screens. Guard dormant PDF mappings so editing a branch to No cannot print retained answers. Correct the city/state/ZIP field to address.line_two(). Remove arbitrary short name limits.

Preserve the supplied NAM102 (Rev 7/23) pending current-packet comparison; this package produces an application, not a complete filing packet. The five-row paper limits currently use an explicit extra-sheet instruction. Narrative scenarios will expose remaining review/overflow/usability gaps.

## Scenario-driven runtime fixes

Add an explicit residence-county question because AssemblyLine does not supply that fallback. Set ask_number=True with a target of one spouse to prevent an unrelated additional-spouse loop. Both were found by exercising the narrative fixtures, not by static linting.

## Testing approach

Use narrative ALKiln story tables plus assertions against downloaded PDF text. Include negative paths, recording-date/deadline boundaries, optional people, long text, and review edits. Save raw artifacts locally and commit only a sanitized execution summary. Keep synthetic unit/template checks in CI. Distinguish failures in test-tool compatibility from actual interview defects; document both, and never turn a failed expectation into a pass without explaining the change.

- Clean GitHub CI exposed an implicit PyYAML dependency in the PDF mapping regression test. Pin PyYAML in development requirements so the test does not depend on the workstation environment.

## Expand to the court packet — 2026-10-04

Quinten explicitly requested the full required packet. Supersede the earlier application-only scope. Compare the live LHI 5664 adult flow (including qualification, birth records, release data, and optional fee waiver) with current NAM101 Rev 2/25. Retain the supplied repaired NAM102 Rev 7/23 because that is also the current court revision. Do not claim pixel identity with the newly downloaded original: there are existing field-overlay differences.

Archive court originals and SHA-256 hashes. Label published NAM103, NAM104, NAM105, NAM107, NAM205, and NAM207 Word forms, using LibreOffice for legacy DOC conversion. Do not fill the judicial order section, judge signature, hearing date, service attestations, execution dates, or notice/no-objection findings. Normalize an invalid legacy core-properties relationship before rendering: otherwise docxtpl creates duplicate ZIP entries and LibreOffice rejects the result. Compact conversion-only spacing in release and inmate forms; long answers can expand naturally.

Generate NAM103 for covered people age 10 and older, including children whose requested names are nonblank. Derive packet names from actual selected people rather than parsing a free-text list. A verified sole-adult post-dissolution exception omits the release and requires certified source documents. Repeated inmate requests and minor-only changes get explicit offramps rather than a false affidavit or adult application.

NAM107 is prefilled only above IT IS ORDERED. The unchanged judicial section is checked against the court original. NAM104 is generated for each listed felony offense, with an explicit person and prosecuting jurisdiction; federal/out-of-state convictions mark the Attorney General recipient. The user still must serve the application and provide actual proof of service.

For included children sharing one non-applicant parent, generate a hearing notice and partially prepared NAM205 when an address is known. When an address is unknown, collect actual search efforts for NAM207; explain that its filed-application statement must be true before signing. Publication awaits a judicial order and newspaper proof. Multiple other parents need further implementation.

FEE102 is a clearly identified DOCX adaptation of the current court form, with legal-aid, listed-benefit, low-income, and fuller financial paths. Preserve every numbered declaration and gather household, income, debt, money, expenses, and property information when required. Use current court instructions for poverty guidelines rather than retaining the LHI interview’s dated dollar amounts. Keep the confidential affidavit out of the combined public filing bundle. Inmates receive FEE201 guidance; that distinct financial affidavit is still a separate manual step.

The court’s NAM101/NAM106 and conditional service, publication, and fee-waiver instructions are downloadable public static documents. Court administration supplies hearing details; the actual server signs proof of service. Legal acceptance, local court requirements, and unusual workflows still need client review.

## Local court requirements and rendering corrections

The downloaded LHI adult packet contains NAM102, NAM103, NAM107, court instructions, and next steps. Its fee and browser advice is dated; use current court guidance instead. The current Hennepin supplement (Rev 2/26) requests a separate proposed order for each person changing their name. Generate those copies with individual captions and relief, retaining the joint application's family facts and leaving the entire judicial section untouched. Link the current official supplement from the checklist and download page. The archived 12/24 PDF is retained for provenance but is not offered in the packet; automated export of the current PDF was blocked/stalled. A known-address Hennepin notice still requires actual certified mailing, a mailing affidavit, and receipts; NAM205 is personal-service proof, not mailing proof.

Missing a parent from a birth certificate does not alone establish a notice exception. Require confirmation of the supplemental guide's marriage/attempted-marriage, Recognition of Parentage, and parentage-order conditions before using the unidentified-parent route. This is a conservative development guard for all counties, not a determination that a court has waived notice.

Include the current blank FEE201 for the inmate fee-waiver route, with eligibility/account-record guidance. It is intentionally a manual financial affidavit, not a filled FEE102 substitution. Visual review found a narrow table cell wrapping the state name and duplicate checkbox list bullets in NAM107. Put state/county text in the wide caption cells and remove duplicate list bullets only from replaced checkbox paragraphs. Preserve numbered findings and the court-only order section.

## Style and scope presentation

Display the adult/minor distinction, five-row limits, and single-other-parent boundary before asking for detailed information. Follow the published adult-name-change interview's pattern of explicit eligibility/preparation metadata. Keep Minnesota legal rules grounded in the Minnesota sources. Use semantic headings in the newly authored fee affidavit/checklist, smaller heading spacing to avoid an orphaned instruction page, and a live printable LawHelpMN hyperlink. Keep official form names and required declarations even when the style checker suggests simpler words.

Separate NAM205's title from the children's current-name field: the original tabbed line does not accommodate several full names reliably. Add a regression asserting that title and names remain distinct. Render parental samples with actual synthetic children instead of a childless default context.

The preview renderer deletes each previous PDF before conversion and requires a new output for every template. A stale preview must never make a failed LibreOffice conversion appear successful. The independent workspace verifier also uses fresh temporary outputs. New packet tests and provenance records distinguish the full browser run from focused verification after final presentation changes.

## Plain-language and question-style review — 2026-10-04

Reviewed screens against plain-language guidance and the Assembly Line "Writing good questions" guide. Weaver-generated labels ("Change the first name of your first listed child to:", "One or more parties…") became short field labels. Statement-style yes/no labels became questions. The intro screen is shorter, and the interview's limits moved into a collapsible section.

Answer for the user where possible. The judicial district is derived from the filing county using the courts table, and the filing county defaults to the user's county (both are dropdowns). The names of included children are computed from the children who request new names, so the user does not retype them. The other parent's address question is on the same screen as the parent's name. This removes the earlier validation that told users to "go back" and enter an address.

Every referral screen now offers a button to edit the answer that triggered it. The divorce-exception screen used to say "go back and turn off the exception" but offered only Restart. The review screen shows answers and follows the interview order. The unused e-signature preview screen, which said the form would be signed "on the next page", was removed. The fee-waiver screens use bulleted lists instead of long sentences.

## Shared LawHelpMN branding — 2026-10-05

Reference the installed `docassemble.LawHelpMNBranding` package directly: `LawHelpMNBranding_custom.css` supplies the Bootstrap theme and `LawHelpMN2x_002_resized.png` supplies the full logo. Set the AssemblyLine organization title and homepage to LawHelpMN. The branding package must be installed on the server. No branding assets or CSS adapters are copied into the interviews.

## Shared theme entrypoint — 2026-10-05

The LemmaLegalConsulting fork now provides `docassemble.LawHelpMNBranding:theme.yml`. Include it after AssemblyLine instead of repeating the theme, logo, and organization settings in each interview. Install the Lemma fork (version 0.0.2 or later) on the server. This supersedes the direct configuration above and matches the shared theme include pattern used by LITLabTheme.


## 2026-11-24: Structured financial and family validation

The applicant is counted once automatically; other household entries carry name, age, relationship, and applicable take-home income. A spouse's income remains separate. Expense categories and property value/debt entries produce the existing FEE102 summary fields and exact decimal totals; negative property equity is preserved. The adapted court template and signature/judicial statements are unchanged.

Guideline data is stored by year with its source and verification date. The 2026 contiguous-states figures were checked against [HHS's 2026 table](https://aspe.hhs.gov/sites/default/files/documents/b1bfa16b20ae9b89d525bc35de7c1643/detailed-guidelines-2026.pdf). Missing-year data invokes a manual comparison rather than a stale automatic result. The existing FEE102 wording uses a strict less-than comparison; at equality the interview gathers the remaining finances and continues to permit the request. [The court's fee-waiver overview](https://mncourts.gov/help-topics/fee-waiver-ifp) describes other grounds and leaves the decision to the judicial officer.

Children may leave all requested-name parts blank when not applying. A nonblank request requires both first and last name, consistent with the screen's full-new-name instruction. Adults entered in the under-18 list get edit links rather than silently entering the minor branch. The filing county now recomputes the judicial district during the main flow so edits cannot leave a stale caption.


## Parent/child packet rules — November 25, 2026

The combined adult packet supports a primary applicant who is each included child's legal parent, established by a birth certificate or court parentage/adoption order, with no uncertain authority. Ask separately for each child about Minnesota residence, the shared address, name-only relief, and other parents. Listing a child does not request a change or require parentage answers. Guardians, next of kin, spouse-only parents, caregivers, uncertain/Recognition-of-Parentage-only cases, child birth-record relief, and adult-birth-record-only plus minor-name combinations get editable referrals, not legal-ineligibility decisions.

The present packet has one non-applicant-parent area. Every included child must have the same identified other parent (confirmed per child), or all must satisfy the truly unknown-parent facts. Mixed groups, known identity with unestablished parentage, a joining spouse parent, death/termination/order exceptions, and uncertain notice go to court/legal help. Sole custody does not waive notice. Users can correct answers or leave a child listed without requesting a change. NAM107 retains all listed children in its family-information finding; its included-child and requested-relief fields use only applying children.

Hennepin known-address notice uses certified mail with return receipt requested at least 14 days before the hearing, an application copy and hearing letter, filing an affidavit, and actual receipts. NAM205 and NAM204 are omitted on certified-mail routes. The required mailing affidavit is not generated; obtain the court's form. Hennepin unknown-address cases remain referrals pending a verified search-affidavit workflow. Elsewhere, ask for the court-confirmed method; unknown methods refer. Non-Hennepin unknown-address routes prepare only a NAM207 request, never an approved publication order.

The unknown-parent checkbox requires truly unknown identity and no other parent on the birth certificate, no marriage/attempted-marriage presumption, no Recognition of Parentage, and no parentage order. Hennepin and Third District published instructions support these conditions; other counties additionally require court confirmation. Reconfirm county-specific instructions after a county change and the shared parent after a name change.

Sources: NAM101/NAM201 Rev 2/25; NAM102 Rev 7/23; NAM202 Rev 1/20; [Hennepin supplement Rev 2/26](https://mncourts.gov/getforms/name-change/form-nam101-supp-dist-4-fourth-judicial-district-supplemental-name-change-guide); Third District supplement July 2025. These rules describe supported automation; court review controls eligibility, notice, and acceptance.

## 2026-11-25: Portable NAM102 appearances and capacity supplements

Preserve the official NAM102 page artwork, wording, checkboxes, and manual execution blanks. Generate embedded TrueType appearance streams for text widgets and vector marks for checked states; retain the form tree and matching widget values instead of flattening the PDF. DejaVu Sans and Droid Sans Fallback are bundled with their redistribution notices. Unsupported code points fail explicitly rather than becoming invisible glyphs; the current stress coverage exercises extended Latin and CJK names, not every writing system or shaping behavior.

Use 9-11 point generated field text. If a complete value cannot fit, replace its field value and appearance with a numbered reference and put the entire original value on a labeled continuation, including the source page and field label. Do not split user text by a character count between a clipped field and an addendum. Keep original dates and signature lines blank. Derive additional manual signature blocks from included applicants who are children age 14 or older; each has the same perjury declaration as NAM102, a printed name, and blank signature/date/place lines. The original minor-name field refers to this sheet.

NAM107's pre-order findings use literal 1-9 labels so repeated orders restart all three numbering groups. Compact only the repeated-order break paragraph to one point to prevent footer-only pages. The court's section beginning IT IS ORDERED remains unchanged at the XML level. Supplemental-page format and court acceptance remain part of the existing P0 client/court review.
