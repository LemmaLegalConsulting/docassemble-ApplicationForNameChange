# Name Change: client review and remaining work

Updated December 11, 2026 after PR #12 merged to main (`2897a06`). Validation and all 58 hosted ALKiln scenarios passed on merged main. See [TEST_RESULTS.md](TEST_RESULTS.md) for evidence and [PACKET_SCOPE.md](PACKET_SCOPE.md) for supported routes.

## Ready for client review

- Native Docassemble application and official six-page fee-waiver PDF, with flattened final downloads, fixed 10-point Helvetica-compatible text, X marks and MM/DD/YYYY child dates.
- Drawing, typed `/s/ Name`, and print-and-sign choices for applicable signers. Requested names and changes agree between the application and proposed order after edits.
- Native child/person objects and currency inputs; no custom interview Python helper modules. Development tools and test data stay out of installed packages.
- Supported adult and documented-parent/child routes; Hennepin individual orders and February 2026 instructions; clear correction/referral paths.
- No overflow or extra signature pages. Full answers are retained; cases exceeding the original forms' space or signature capacity get correction/self-help guidance before final downloads.
- Official blank Affidavit of Service - Combined for felony notices, completed by the actual server after delivery. Parental personal service retains its separate name-change forms. Certified-mail guidance distinguishes receipts/letters from additional court-required proof.
- Fee-waiver information stays separate from the public court bundle. Printed instructions use full form titles while official form identifiers remain on court documents.

## Client decisions before launch

1. Approve the sample applications, orders, dates, signature presentation, fee-waiver answers and plain-language instructions, or identify corrections.
2. Confirm permitted felony service methods and how the Combined affidavit's party labels should be completed for name-change cases. The client selected this form while awaiting court guidance; its mailing choice does not establish that mailing is authorized.
3. Supply the approved Hennepin certified-mail affidavit. The app explains that it must be obtained separately. Do not substitute a personal-service or first-class-mail statement. Hennepin unknown-address cases continue to receive search-affidavit guidance/referral.
4. Confirm production Docassemble hosting, support/contact details and launch approval. The review site presents fictional examples and feedback; it is not a hosted interview or a filing service.

## Final usability and review package

Completed December 11: refreshed the three fictional examples from the passing merged-main artifact, preserved their source PDFs and provenance, and published the existing review site without widening its audience. The review page's narrow layout, feedback saving and downloads were checked. The isolated interview mobile rerun passed all 3 scenarios/75 steps at 320px and 390px, including review edits, signatures, keyboard navigation and downloads. The supported scope is ready for client review. In-app local session resets remain recorded; responsive Chromium checks do not replace physical-phone or full screen-reader testing.

## Later scope, not required to collect client feedback

- Minor-only and existing-case birth-record packets, broader guardian/next-of-kin cases, multiple other parents, and an inmate financial interview. Current unsupported cases receive guidance; the inmate fee form remains a blank official download.
- Additional combinations of family edits, languages/writing systems and companion-form capacity. Do not restore overflow pages without a new explicit decision.
- Dedicated screen-reader/tagged-PDF evaluation, physical-device testing, translations and remaining plain-language/template-semantics findings. Preserve court declarations.
- Annual poverty-guideline/form maintenance and monitoring of genuine expiry/session errors. Tests must continue to expose failures rather than suppress them.

Historical continuation-page and custom PDF-rendering decisions were superseded by the native, no-overflow implementation. Keep historical evidence in the dated records; do not treat those earlier designs as current work requirements.
