# Name change packet scope and comparison

Implementation updated December 10, 2026 with client service-form feedback; parent/child court review was performed November 25, 2026. This is a development implementation for an adult application, including a spouse and up to five children requesting name changes. It is a packet preparation tool; court approval, filing, execution, and service still happen separately.

## What the packet generates

| Form or document | When included | Remaining real-world action |
| --- | --- | --- |
| NAM102 application, current court revision 7/23 | Supported adult route | Review and sign; included spouse and minors 14+ also sign |
| NAM103 criminal-history release | Covered people age 10+; omitted for verified sole-adult dissolution exception | Sign; court/BCA completes verification |
| NAM107 proposed order | All supported routes; separate copies for each requesting person in Hennepin | Court completes hearing/service findings, judicial relief, and signature |
| NAM104 felony notice and official blank SOP105 Combined service affidavit | Each disclosed felony, with selected person and jurisdiction | Serve the authority and application; federal/out-of-state cases also require Attorney General notice. Confirm allowed method/party labels with court staff; actual server completes a separate proof for each recipient after service and files it |
| NAM105 inmate affidavit | First request during this confinement | Review the confinement declaration and reason, then execute |
| Hearing notice and NAM205 personal-service affidavit | Included children with one identified other parent and known address | Obtain hearing details; actual server completes delivery facts and affidavit |
| Hearing notice and NAM207 publication request | Identified other parent with unknown address outside Hennepin | File application before signing its declaration; judge decides alternative notice; newspaper supplies publication proof |
| Official FEE102 PDF, Rev 07/24 (six court pages) | Non-inmate fee-waiver request | Review financial declarations, sign, attach proof, file confidentially |
| Official blank FEE201 | Inmate fee-waiver request | Check eligibility, fill financial affidavit, obtain correctional account records and authorization |
| NAM101, NAM106, conditional NAM204/NAM206/FEE101, current Hennepin guide link | Applicable instructions | Follow current court and county requirements |
| Hennepin certified-mail instructions | Known-address other parent in Hennepin | Obtain court mailing affidavit; actual mailing, delivery records, and affidavit are still required |
| Personalized next steps | All supported routes | Review the checklist with the forms |

FEE102 uses the official six-page court PDF with native answer bindings. Original page artwork, wording, court instructions, identifiers, and QR codes are preserved. The final application and fee PDFs are flattened; internal previews retain fields for review/signature checks. No continuation pages are generated. Full answers that exceed field or row capacity lead to correction/self-help guidance before final downloads. The fee request is individually downloadable and excluded from the combined public court bundle. Other documents may also contain sensitive information; follow the court's filing classifications.

## LHI comparison actually performed

A synthetic adult walkthrough of [the replacement LHI interview, 5664](https://lawhelpinteractive.org/Interview/GenerateInterview/5664/engine) reached completion and downloaded its assembled Word packet. The route used an adult with no spouse, children, criminal history, property interests, or fee waiver. Qualification questions, birth-record choices, background-release information, the fee-waiver choice, and final assembly were inspected. The downloaded packet contains next steps, court instructions, NAM102, NAM103, and NAM107, confirming that application-only output was insufficient.

The LHI launch identifies a 2019 update. Its instructions include dated fee figures and Internet Explorer advice. Those statements were not carried forward. Detailed family/felony/fee-waiver branch parity has not been established. The original interview ZIPs and client-approved examples remain useful for that review. Raw browser pages/session URLs and synthetic LHI downloads stay outside Git.

## Current primary sources

- [Current adult packet](https://mncourts.gov/getforms/name-change/forms-packet-name-change), including NAM101 Rev 2/25.
- [All name change forms](https://mncourts.gov/getforms/name-change), including the NAM103/104/105/107/205/207 sources.
- [Hennepin supplement, Rev 2/26](https://mncourts.gov/getforms/name-change/form-nam101-supp-dist-4-fourth-judicial-district-supplemental-name-change-guide).
- [Fee waiver forms](https://mncourts.gov/getforms/fee-waiver), including current FEE102 and FEE201 Rev 07/24.
- [Matching LawHelpMN resource](https://www.lawhelpmn.org/self-help-library/legal-resource/name-change-minnesota-court-forms-and-information).

Archived originals, retrieval dates, URLs, and SHA-256 hashes are in `reference/court-originals/manifest.json`. Every automated template's labels are inventoried separately from official static downloads.

## Boundaries still needing work

- Minor-only applications use a separate court packet (NAM202); this adult interview provides a referral. Prior-granted-name birth-record replacement in an existing case (NAM113/114) is not implemented.
- Multiple non-applicant parents and requests exceeding the original forms' row or signature capacity are outside supported automation. The application retains fixed 10-point text and its original pages/signature spaces. Full answers are preserved and routed to correction/self-help guidance; no automated sheets, continuation pages or extra minor-signature blocks are added.
- Hennepin's certified-mail affidavit is not generated; NAM205 must not be used as mailing proof. Confirm the prepared individual orders and local service workflow with court/client reviewers.
- Publication newspaper notices/proof, contested objections, and repeat inmate constitutional-right cases are not automated. Felony packets include the official blank Affidavit of Service - Combined at the client's request, pending further court confirmation of the applicable service workflow. It does not establish that any method is authorized or service occurred; delivery facts/signatures remain for the actual server afterward. Judicial approval and actual completed service cannot be prefilled.
- The unidentified-parent route uses a conservative confirmation of all four Hennepin guide conditions; local court review still controls notice.
- Household, expense and property disclosures use structured entries. The sourced annual guideline comparison has a stale-year fallback; court review still controls eligibility and local acceptance.

See [IMPROVEMENTS.md](IMPROVEMENTS.md) for the next work in priority order and [TEST_RESULTS.md](TEST_RESULTS.md) for actual checks.

Supported combined child requests require the primary adult to be a documented legal parent of each included child, shared-address and six-month residency answers, and name-only relief. Other authority, parentage, mixed-parent, and special-notice cases receive editable referrals. Certified-mail routes omit NAM205. The current Hennepin guide is linked; the archived 12/24 copy is not distributed. See DECISIONS.md for the detailed rules.

Listed-only children remain in the required family-information sections of NAM102 and NAM107. They are omitted from included-applicant/requested-relief sections and individual criminal-history releases; both adult-only and individual-child recovery paths are covered by Docker tests.
