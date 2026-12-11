## December 11, 2026: Mobile usability rerun completed

The clean isolated Chromium rerun completed: **3 scenarios and all 75 steps passed**. Covered adult requested-name edits/re-signing, Hennepin parent/child signature choices and separate orders, and spouse signing with a confidential fee request. Audited **103 screen observations at 320px and 390px**, with zero horizontal-overflow findings and zero unlabeled observed form controls. Keyboard Tab navigation reached the review/edit and document controls in each scenario; PDF download assertions passed. Raw evidence remains ignored in .alkiln-artifacts/client-ready-2026-12-11/responsive-final.

This supersedes the pending responsive-run status below. The earlier engine-restart interruption remains preserved, and in-app browser session resets were not suppressed or called fixed. The independently completed rerun supports client review of the current scope. Physical-device and full screen-reader/tagged-PDF evaluation, remaining court service confirmations, production hosting/support and client launch approval remain separate. See validation/client-review-ready.json for the consolidated record.

## December 11, 2026: Merged-main client review refresh

Both main workflows passed after PR #12 merged; all 58 hosted ALKiln scenarios passed on 2897a06 (run 48815041579). Refreshed all three fictional examples from that exact passing artifact and preserved all 12 source PDFs byte-for-byte. Verified flattened application/fee downloads, the numeric child DOB, one-page fillable checklist, every local link and download. Rendered and visually inspected every sample page plus the checklist and official blank service supplement. Updated the existing review site without changing its audience. See validation/client-review-ready.json for provenance and deployment.

The review page passed a 320px layout check, keyboard skip/focus checks, feedback persistence and response/ZIP downloads. The in-app local interview repeatedly showed session/page-expiry resets. An independent Docker mobile audit was interrupted by another agent restarting the engine, with a 504 page in its partial report; it is not a passing usability run. Preserved that report and started a clean isolated rerun at 320/390px. Physical-device and full assistive-technology checks remain separate. No application logic was changed during this review refresh.

## December 10, 2026: Correct the remaining long-property regression and publish service updates

The preceding full GitHub run successfully set up the server and passed validation, then passed 57 of 58 browser scenarios. Its only failure expected a final download for an oversized property description, which correctly reached native form-capacity guidance. Updated that legacy scenario to require the guidance, self-help link and blocked final application/order/release downloads. The complete 1,622-character fixture row is unchanged; no answer was shortened and no overflow pages were restored. Real native PDF tests now cover a fitting property description and an oversized description that retains its full field value while routing to guidance.

**62 Docker tests passed. Four focused browser scenarios passed** in run 20261210-142303: the corrected long-property case, CJK output, Hennepin certified-mail proof and the felony Combined-form download. This includes the December 10 service-form changes described below. Existing style/interview checks report 0 errors, 17 warnings and 52 informational findings; the official form and four instruction routes were visually reviewed. The full hosted suite must run again on the updated PR; these focused passes are not a new full-suite result.

## December 10, 2026: Client service-form feedback (local)

Added the official, unchanged SOP105 Affidavit of Service - Combined as a blank native static download only for felony-notice packets. The blank form is excluded from the ready-to-file court bundle. Instructions explain court confirmation of delivery methods and party labels, actual-server completion only after service, separate proof for each recipient, and the additional Attorney General recipient for federal/out-of-state convictions. Retained NAM204/NAM205 for personal parental service, signed NAM207 guidance on the supported unknown-address route, and Hennepin's February 2026 affidavit/14-day rules. Other counties' certified-mail instructions explain return-receipt/hearing-letter proof and ask whether further proof must be filed.

**62 Docker tests passed**, including three new checks for conditional inclusion, unchanged official PDF, recipient-specific instructions, and different parental proof methods. **Two focused Docker browser scenarios passed, 30 steps**, in local run 20261210-141500: Hennepin certified mail omits SOP105, NAM204 and NAM205; the felony route downloads the official Combined form and revised guide. The style/interview checker reports **0 errors, 17 warnings, 52 informational findings**, with automatic URL checks disabled; relevant official court sources were checked separately online.

Rendered and visually inspected the official blank PDF and four synthetic instruction routes (parental personal service plus Minnesota felony; generic certified mail plus federal felony; Hennepin certified mail; unknown-address publication request). All four guides use two pages without clipping or empty pages. Wheel/source builds pass existing resource/exclusion checks; the wheel includes the unchanged SOP105. No new runtime helper modules or overflow forms were added. Changes remain local and unpushed; the previously reported PR #12 long-answer browser failure is separate and unresolved by this service update.

## December 8, 2026: PR #12 package-installer compatibility

The GitHub server action reached a healthy Docassemble server but failed in its hidden `dainstall` step before running any interviews. Reproduced with docassemblecli 0.0.25: Requests 2.34.2 rejects its NamedTemporaryFile multipart upload with `TypeError: a bytes-like object is required, not '_TemporaryFileWrapper'`. Constrain Requests to 2.32.5 only for the isolated-server action's installer environment. Application runtime dependencies are unchanged.

The working upload then exposed Docassemble 1.10.7's package-name detection: a settings-free setup.py takes priority over pyproject.toml and causes HTTP 400, "Could not find name of Python package". Remove the unnecessary stub so Docassemble reads the existing pyproject.toml directly; keep all package settings consolidated there.

The exact docassemblecli installer, using the constrained Requests version, successfully uploaded and installed the corrected checkout through the local Docker API, restarted the server, and returned 0. All **59 Docker regression tests passed**. Both distribution builds passed resource/exclusion checks without setup.py; version remains 1.0. Workflow parsing and single-run triggers passed checks. These are local results; a fresh GitHub PR run is needed to confirm the hosted environment.

## December 7, 2026: Lean package and development cleanup

Removed unused DejaVu/Droid fonts and licenses, the disabled installed December 2024 Hennepin guide, and its packet wiring. The archived guide remains under reference/court-originals; February 2026 guidance and county rules remain active. Feature stories, test fixtures, development tools and QA reports are excluded from both distribution formats. FEE102 field-build metadata moved to tests/fixtures. Package settings now live in pyproject.toml, with version 1.0 read from the existing namespace; setup.py is a compatibility entry point and setup.cfg is removed. The legacy runner is removed, while Docker and GitHub use the shared runner. The summary tool explicitly distinguishes focused coverage from a full suite.

**59 Docker unit tests passed** (host: 53 passed, six native-only skips). The interview/style checker reports **0 errors, 17 warnings, 52 informational findings**. **Seven focused Docker browser scenarios passed** in run 20261207-153734: adult edit/re-signing, Hennepin family DOB/signatures/current guide, spouse and confidential fee signatures, long-name/declaration capacity guidance, CJK output, multiple minor-signature capacity guidance, and financial recalculation after edits. No full-suite or GitHub run is claimed.

Verified wheel and source archives exclude test stories, build metadata and removed assets, retain required templates/fonts/runtime JSON, and preserve version 1.0 and dependencies. The wheel is 8,273,587 bytes, about 25% smaller than the preceding build. Rebuilding from the source archive matches every wheel file. The installed Docker package has 34 resource/namespace files and no interview helper modules. Source PDF hashes match the prior tested fixes; numeric DOBs, fixed fonts/heights, X marks, native final flattening and no-overflow behavior remain covered.

Pruned 58 older test/debug directories, freeing about 794 MiB after verifying all resolved deletion paths remained inside the artifact directory. The latest two December 4 passing runs, client-review deliverables and current reports are retained. Historical sanitized records remain, but older raw report paths may have been pruned. Changes remain local; nothing was pushed or published.

## December 4, 2026: Native people objects and currency; no interview helper modules

Replaced numbered child answer variables with requested_first/middle/last attributes on each ALPeopleList member. One generic ALIndividual question gathers them. Review links and the original PDF field mappings point to those attributes. The original numbered PDF field identifiers remain unchanged; editing.py and UUID/row remapping are removed. Existing per-child saved tuples migrate once without overwriting newer attributes, then are deleted.

Felony-notice choices use native object_radio and store the actual person. The YAML requires reselection if that person stops applying, preserving the existing warning and preventing silent reassignment. Parent-exception confirmation context also references people directly. Signature content checks are a YAML expression with comprehension-local PDF readers; only the digest is retained, and substantive edits still require fresh signatures.

Every monetary input retains Docassemble's native currency datatype and native nonnegative input constraints. Displays use currency(). Exact-cent arithmetic is in the YAML flow; no custom money datatype or validation.py remains. The signing.py module is also removed. The installed distribution contains only the two namespace Python files, with all interview logic in YAML and development scripts excluded.

**57 Docker tests pass**; the host passes 51 and skips six native-only checks. The additional coverage uses the real ALPeopleList through deletion, readdition and pickle restoration, verifies native currency declarations and exact-cent arithmetic, checks prior per-person answer migration, executes the object-recipient guard, and tests the actual YAML signature check for metadata independence and absence of leaked PDF objects. The checker reports **0 errors, 17 warnings, 52 informational findings**.

**14 distinct browser scenarios pass** across runs 20261204-144111 and 20261204-145007. Core checks cover editing/re-signing, child deletion/readdition, removed notice recipients, structured financial edits and partial child names. The second batch covers Hennepin family DOB/signatures and current guide, spouse/fee signing/privacy, long declarations, CJK names, multiple signing-age minors without added pages, guardian recovery, county exception recovery, mixed-parent recovery and county changes. The normal 90-second story setting is retained. No full-suite or GitHub run is claimed.

Original PDF templates were not changed by this migration. Fixed fonts/heights, X marks, numeric child DOBs, flattened final downloads, direct FEE102 bindings, native signatures and no-overflow behavior are preserved. Raw artifacts remain ignored; validation/final-pdf-review.json records sanitized results and current hashes. Nothing was pushed or published.

## December 4, 2026: Native YAML behavior replaces suitable helper functions

Parent-authority, parent-notice grouping and county-method conditions are now direct YAML flow rules; family_eligibility.py is removed. Name checks use each question's native validation code. Requested-name snapshots use direct object assignments. Native undefine() clears signature choices/consent. Financial review uses Mako iteration and currency() on the actual objects; unused summary variables and the expense dictionary are removed. Guideline JSON loading and current-year calculation are beside the existing missing-year/manual-confirmation flow in YAML.

Only three small runtime modules remain, exposing five functions: legacy person/row matching and reassignment, exact-cent arithmetic, and a fingerprint of reviewed draft content. The latter remains in a function to keep PDF reader objects out of saved interview state. No custom functions were simply copied into YAML definitions.

**All 55 Docker tests pass**, with 50 host passes and five native-only skips. Tests now execute the actual YAML route rules, name validation, financial calculations/review text, and signature-reset actions. Known/unknown-year thresholds, boundary comparisons, underwater equity, actual dependent relationships, list edits, and metadata-independent signature invalidation remain covered. The checker reports **0 errors, 17 warnings, 52 informational findings**.

**All 11 targeted browser scenarios pass** in local run 20261204-135722: the three client-signing stories; child deletion/readdition; removal of a felony-notice recipient; Hennepin unknown-address referral; guardian recovery to adults only; county notice-exception recovery; mixed-parent recovery; structured finances through multiple edits; and partial child-name validation. The stories retain the normal 90-second step setting. No full-suite or GitHub run is claimed.

Direct FEE102 bindings, fixed answer fonts/heights, X marks, flattened final downloads, child DOB formatting, native signature placement and no-overflow behavior are retained. Original PDF templates were not modified by this helper cleanup. DEVELOPMENT.md records what moved and why the three remaining helpers are still needed. Changes and reports remain local; nothing was pushed or published.

## December 4, 2026: Direct fee-waiver YAML and Python-file review

Removed the fee mapper module and both duplicated answer dictionaries. All 117 FEE102 fields now bind directly to interview answers in fee_waiver_pdf.yml. Row groups retain references to actual household/property objects; skipped branches leave fields blank without requesting hidden answers. The template builder no longer generates YAML bindings. A one-time comparison before deleting the old mapper matched every field across 100 fictional cases.

**55 Docker tests pass** (50 host tests pass; five native-only tests skip on the host). Added regressions cover uncollected legal-aid financial answers, hidden/cleared other-expense descriptions, all 117 field bindings and the removed module. The checker reports **0 errors, 17 warnings, 52 informational findings**. All three focused ALKiln scenarios in local run 20261204-115005 pass: distinct spouse/fee signatures with confidential fee output, legal-aid skipping of financial fields, and structured finances with expense/property/income/person edits and fresh PDF totals.

Reviewed every remaining Python file's role and caller in DEVELOPMENT.md. Four application helpers remain for person-linked edits, financial/name validation, parent/child routing and signature resets. Template builders and test tools remain in the repository. A clean wheel inspection verifies that none are installed: only the four runtime helpers and two namespace files are present, while required PDF templates/fonts remain included. Both packaging configurations restrict discovery, and pyproject.toml now declares the existing pinned pypdf dependency rather than relying only on setup.py or CI installation.

Font, child DOB, native flattening, signatures and no-overflow behavior are retained. Changes remain local; no GitHub push or published site update was made.

## December 4, 2026: Native Docassemble documents without overflow

Replaced NameChangeApplication and OfficialFeeWaiver with standard ALDocument attachments and removed document_layout.py and pdf_layout.py. YAML selects the rendering font, keeps previews editable internally, and uses Docassemble's native final flattening and drawn-signature placement. Both forms retain exactly six official pages. Original court page content streams compare byte for byte with main. Added fields use fixed 10-point Helvetica-compatible text, 14-point maximum single-line heights, X checkbox artwork and numeric child DOBs. The existing minor signature line is filled directly; no signature sheets or overflow pages are produced. Capacity and font-coverage limits lead to correction/self-help guidance before final downloads.

**53 Python/template/native-engine checks pass in Docker**, including all five DOB cells, Unicode, flattened outputs, X marks, native drawn adult/minor/fee signatures, editable previews, ordinary blank fee cells, excessive row counts, long answers and saved-state restoration. Host checks pass 48 tests and skip the five Docker-only engine checks. All 10 navigation/expiry checks pass. The interview checker reports **0 errors, 17 warnings, 52 informational findings**. All 57 installed production files match the local checkout; neither removed renderer remains installed.

**Nine distinct targeted ALKiln scenarios pass across completed local runs**: Hennepin family signing/DOB/current-guide output; adult signing after edits; spouse/fee drawn signing and confidentiality; CJK names; long declarations needing space guidance; multiple signing-age minors needing guidance; SNAP; full financial details; and financial edits with visible PDF field/totals checks. Runs 20261204-111933, 20261204-112254 and 20261204-113442 contain the latest passing results. The first batch exposed false warnings from native template sample text in blank cells. The first fix exposed non-restorable PDF objects in interview state; that superseded run was stopped. The final implementation reads actual draft values and keeps only plain strings, with a pickle round-trip regression, and the affected routes were rerun successfully. The normal 90-second story setting was retained.

Actual native family, Unicode and fee PDFs were rendered and inspected locally. No full-suite or GitHub run is claimed. Raw reports remain ignored in .alkiln-artifacts; validation/final-pdf-review.json records the sanitized results and source hashes. Nothing was pushed and the published review site was not changed.

# Verified local packet tests

## December 3, 2026: Child dates, answer fonts, and flattened final PDFs

All five child DOB cells now use MM/DD/YYYY. The prior long-date string could not fit and was replaced by a numbered continuation reference. Leading-zero, leap-day, five-row, and unused-row regressions verify that valid dates stay in the original table with no DOB continuation.

Added answers use bundled, embedded Helvetica-compatible Liberation Sans, with DejaVu/CJK glyph fallback. Filled-field font sizes are capped at 10 points, falling back to 9 when necessary regardless of field height. Final application and official FEE102 downloads paint prepared appearances into page content and remove widget annotations, the AcroForm tree, and unreferenced objects. Internal unsigned previews retain their fields. Existing financial logic and original court page artwork are unchanged.

**58 Python/template tests pass both locally and inside Docassemble's Docker runtime.** New checks verify the flattened application against the expected painted field names/types and verify every FEE102 answer, X mark, Unicode typed signature, and absent editable controls. Browser field/financial assertions now read actual painted appearances when downloads are flattened. Interview checks report no issues; JavaScript syntax and diff whitespace checks pass. All 47 installed production files match the local source. The synthetic five-DOB table and all six flattened fee-form pages regenerated from the earlier passing financial example were visually inspected.

Browser verification is incomplete. An initial attempt used a stale local API credential. Authenticated runs hit server timeouts and session/navigation errors before downloading the forms; a local-only 300-second step limit did not resolve them (two scenarios failed, 37 steps skipped). The repository's normal 90-second fixtures remain unchanged. Raw local reports are under `.alkiln-artifacts/child-dob-fix-2026-12-03/`; no passing end-to-end run or remote GitHub run is claimed for these changes.

## December 2, 2026: PDF verification and automatic working-branch tests

The final CI PDF check now compares field names and field types against the application template, excluding only the applicant/spouse drawn-image placement fields. It also verifies that every expected field has a page widget. This replaces the outdated 152-field count; current completed applications retain 156 answer/signing fields. Existing canonical-value, checkbox-state, embedded-font, font-size, and appearance checks remain active.

All **53 local Python/template tests pass**, including regressions that reject a same-count field substitution and a changed field type. The corrected checker also passes against **all 30 generated applications** in the artifact from GitHub run `46933550779`, whose 58 interview scenarios and 772 steps passed before the obsolete count assertion failed. Earlier saved development PDFs from before image-placeholder cleanup are correctly rejected.

ALKiln keeps its pull-request triggers and now also runs on pushes to `codex/**` working branches, alongside `main`. Explicit PR events include updates (`synchronize`) and ready-for-review. Push and PR runs for the same repository/branch share a cancellation group so the latest run replaces duplicates. The prior missing PR-triggered run is not attributed to a confirmed GitHub root cause; branch pushes provide an independent automatic trigger. A new remote run must still complete before merge readiness is established.

## December 1, 2026: Official FEE102 replaces the adaptation

The application now fills the official six-page FEE102 PDF (Rev 07/24). The former Word adaptation and its builder output are removed. Unit checks compare every original court page content stream and media box byte for byte. The source has 117 answer/signature-placement widgets; completed output removes only the drawn-image placement widget and retains 116 editable answer fields. Court wording, identifiers, instructions, and QR codes remain intact. Confidential, labeled continuations preserve overflowing names, narrative answers, household rows, income rows, and property entries.

**50 Python/template tests pass.** Interview checks report **0 errors, 16 warnings, 50 informational findings**; source-only whole-project checks report **0 errors, 31 warnings, 61 informational findings**. The tests cover skip routes, explicit income and marital boxes, hidden-answer clearing, expenses and equity, poverty equality, Unicode appearances, and overflow.

Docker run `20261201-154241` passed seven scenarios; the signature and long-answer cases timed out during startup/navigation. Both passed the focused warmed-server rerun `20261201-155723`, with unchanged application files. All **nine distinct scenarios pass on their latest run**. Actual outputs verify the six official pages, selected SNAP/legal-aid boxes, drawn signature on court page 6, financial/household/property edits, below-guideline clearing, and removal of the fee request. Canonical-field assertions replace prose assertions tied to the removed adaptation.

All six filled court pages and the actual drawn-signature page were visually inspected. The long-answer output has the six original court pages plus two confidential continuation pages; both continuations were inspected without clipping or missing end markers. All 45 application/form-data files in Docker match the local checkout. Results, original-source hash, and scope are recorded in `validation/official-fee102-review.json`. These are focused local tests; the full GitHub workflow has not been run for this change.

## December 1, 2026: Client signing and document feedback

Implemented optional drawn, typed `/s/ Current Name`, and print-and-sign choices for the appropriate people on the application, releases, fee affidavit, and inmate affidavit. Changed reviewed content requires updated unsigned-draft review and fresh signatures. Changing to print clears prior electronic signatures. Service, post-filing, and judicial execution areas remain blank. PDFs retain editable answer and checkbox fields; the two drawn-image placement widgets are removed after their images are applied.

**44 Python/template checks and 10 navigation/expiry checks pass.** The interview checker reports **0 errors, 16 warnings, 50 informational findings**; the source-only project check reports **0 errors, 31 warnings, 62 informational findings**. Warnings include inherited document structure and long official/legal wording.

Nine distinct focused Docker scenarios pass on their latest runs across the recorded revisions. Coverage includes typed/drawn and separate spouse/minor signatures, corrected names in both application/order, re-signing after edits, removal of electronic signatures for print signing, Hennepin certified mail, switching out of and back into Hennepin, extended-Latin/CJK content, and five-child pagination. The final edit/signing-choice scenario passed all 32 steps on run `20261201-144026`. These focused runs are not a full-suite run on one final revision. See `validation/client-feedback-review.json` for results, corrected failures, source hashes, and scope.

Visual review inspected canonical renders of all four changed Word templates and generated application/signature/fee pages. It caught the original drawn-image page association error, now fixed. A real pointer-stroke fixture replaces ALKiln's default dot; the image assertion uses Docassemble's Python runtime. Printed signing blanks and X marks remain available. Official application page content streams/media boxes and the proposed-order judicial XML are unchanged. The mailing affidavit still awaits the client's approved template.

## November 30, 2026: Manual mobile and accessibility review after PR 9

PR 9 was merged and local main fast-forwarded to `9e6626d`. With the user's confirmation to accept the terms for a fictional session, a hands-on Hennepin adult/child case reached the document screen on mobile. Checks exercised required-field errors and their accessible descriptions, keyboard radios/checkboxes, labelled date inputs, conditional fields, guardian referral and keyboard recovery, parent notification, SNAP fee request, answer review, editing, and regenerated document values.

Four observed issues were fixed locally on `codex/manual-accessibility`: the review-menu button overflowed at 320px; download-button padding caused phone overflow; review controls all exposed only “Edit”; and requested-name review summaries could show an earlier value until Resume. The narrow stylesheet, answer-specific accessible labels, and live name summaries were verified in the browser. Final review and download pages measured equal scroll/client widths of 305px at a 320px viewport; downloads also fit the 390px viewport. Normal viewport and the original Docker configuration were restored. The package version is 1.0.2 for the new static assets.

The same fictional edit was checked in regenerated files: the application field held the changed surname and the proposed order text held the changed full name. Four representative PDFs have structure trees, marked-document flags, declared language, and extractable text; all 152 application fields have tooltips. This does not establish correct screen-reader reading order. No physical-device or installed screen-reader speech audit was performed.

All **33 Python/template tests**, including four new review-name regressions, and **10 navigation/expiry tests** passed. JavaScript syntax passed. The checker reports **0 errors, 14 warnings, 43 informational findings**. See `validation/manual-accessibility-review.json` for the final Docker regression result, observations, source hashes, and remaining scope limits. These are targeted manual checks, not a formal WCAG conformance certification.

## November 30, 2026: Self-guided wording and instructions

The application keeps the agreed supported applicant scope, separate court-specified mailing/search forms, and existing fee-waiver process. Interview explanations and printable next steps now use everyday language for parent records, delivering papers, proof of mailing, benefits, income, expenses, and private financial filing. Eligibility conditions, calculations, and official court declarations are unchanged.

Validation: **29 Python/template tests passed**, **10 navigation/expiry tests passed**, and the interview/style checker reported **0 errors, 14 warnings, 43 informational findings**. The warnings remain review items, including long labels and inherited/conditional guidance. Strictly rendered adult/fee, Hennepin-parent, and correctional-facility instruction examples produced four pages total. Every page was visually inspected. Desktop screenshots of two referral messages were also inspected.

Docker runs `20261130-112501`, `20261130-113055`, and `20261130-113559` cover **16 distinct scenarios, all passing on their latest run**. Coverage includes adult forms, both fee-request paths, correctional-facility forms, personal delivery, Hennepin certified mail and unknown-address guidance, parent-record/residence/request referrals, county confirmation, and correcting/removing child requests. Initial failures were old wording assertions; two follow-up failures concerned straight versus curly apostrophes. The assertions were updated to verify the intended guidance without fragile punctuation matching, then the affected cases passed. Original reports remain retained.

`validation/self-guided-review.json` records source hashes, per-run totals, and the latest status for each scenario. Raw fictional reports and downloads stay ignored under `.alkiln-artifacts/`. This is focused regression and layout verification, not a completed manual mobile/accessibility audit or a public-release approval. Manual browser testing still stops before accepting the terms of use pending user confirmation.

## November 25, 2026: GitHub container dependency setup

The first PR #7 isolated browser run (`45640989660`, head `f9ee64f`) failed at interview import with `ModuleNotFoundError: No module named pypdf`. Host-side PDF validation dependencies were installed successfully, but the Docassemble container used a separate virtual environment. This failure did not exercise the document stress assertions.

The workflow now copies `requirements-runtime.txt` into the disposable container, finds its Docassemble virtual-environment Python, installs the requirements there, and explicitly imports `PdfReader`, `PdfWriter`, and ReportLab before restarting web workers. The runner-side installation remains for checking downloaded PDF files. The workflow YAML, Bash syntax, step order, and exact in-container installation/import block were verified against the pinned local image. Application and template code are unchanged by this setup repair. A new PR-triggered run will verify the fix on a fresh server; the earlier failure is retained rather than rerun on the old revision.

## November 25, 2026: repaired document stress failures

Implemented the four layout repairs from the baseline below. Docker verification on the final installed application/renderer/order hashes passed **9 scenarios / 208 steps**, covering the three stress cases, all four editing-reliability cases, the ordinary adult route, and county changes. **25 Python regressions and 10 navigation/expiry checks pass.** Scoped YAML/style checks: **0 errors, 6 warnings, 10 informational findings**. See [the sanitized baseline and repair record](validation/document-stress-review.json).

- NAM102 has embedded DejaVu/Droid TrueType appearance streams and vector checkbox marks. Tested CJK and extended-Latin names render in both Poppler and MuPDF, with no Poppler font diagnostics. All 152 canonical fields remain, and values match their widgets. A standalone validator also checks embedded fonts, 9-point minimum generated text, and all 25 checkbox states in downloaded applications.
- Complete values that cannot fit at 9-11 points move to numbered, labeled continuation entries. The field and its logical value contain the same reference. Full 7,531-character statements and 2,999-character property descriptions were independently compared against the continuation body text after removing navigation headers/footers. No content is split by a character-count threshold at a clipped field boundary.
- Each included child age 14 or older gets a separate blank manual signature/date/place block with the original NAM102 perjury declaration and full printed name. Removing the first of three signing-age minors regenerates two blocks and removes the former child's block. No signatures or execution dates are automated.
- All three NAM107 numbering groups restart (findings 1-9), and one-point loop-break paragraphs remove footer-only pages. The six-order stress packet decreases from 22 to **18 pages**, with no footer-only pages. After removal of a child, five orders occupy 15 pages. Regression tests retain exact original XML for the judicial section beginning IT IS ORDERED.

Rendered 13 final stress PDFs / 88 pages, including the before/after family-edit downloads. Cross-rendered all stress application pages in Poppler and MuPDF and inspected names, continuation boundaries, checkboxes, signature space, and order numbering/pagination. The final geometry scan flags **no off-page spans or text below 8 points**. Local artifacts: `.alkiln-artifacts/20261125-085331` and `.alkiln-artifacts/document-stress-fixed/`.

An earlier intermediate run (`20261125-084456`) passed 3 scenarios / 41 steps. Visual inspection then caught the remaining decimal list groups and checkbox fallback marks; both were fixed before the final run and gained explicit regressions. The first repair attempt (`20261125-084217`) failed at interview load because zip package updates did not install the newly declared pypdf dependency. The local installer now installs `requirements-runtime.txt` in Docassemble's virtual environment before restarting workers. The local viewer cleanup also handles processes exiting during `/proc` enumeration; application input errors and expiry/security failures remain failures.

These results cover the synthetic configurations and writing systems tested. Court acceptance of continuation/signature supplements, other writing systems/shaping, broader companion layouts, and the remaining accessibility/client review are still open. The older baseline evidence below is retained for comparison.

## November 25, 2026: local document stress and layout review

Reviewed merged main at `88f9953` in the existing `namechange-test` Docker container. SHA-256 comparisons confirmed that all 14 installed question/template files match this checkout. All names, property descriptions, and declarations are synthetic. No application code or court templates changed; nothing was pushed to GitHub.

Added `docassemble/ApplicationForNameChange/data/sources/document_stress.feature` and the optional local rendering helper `scripts/review_stress_pdfs.py`. Run the feature explicitly with `tests/run_local_docker.py --tags '@document_stress'`. These are **known-failing stress regressions**, not a green release suite. The renderer needs local PyMuPDF and Pillow; rendered PDFs, page PNGs, contact sheets, geometry, stored-field comparisons, and failed artifacts remain under ignored `.alkiln-artifacts/document-stress-review/`. The sanitized record is [validation/document-stress-review.json](validation/document-stress-review.json).

| Configuration | Application | Proposed orders | Releases | Other |
| --- | --- | --- | --- | --- |
| Long accented names; 7,531-character declaration; 2,999-character property description | 9 pages | 6 pages | 1 page | Fee waiver 3 pages; next steps 1 page |
| CJK current/requested names | 6 pages | 3 pages | 1 page | — |
| Adult and five children with long names; three minors age 14+; Hennepin | 7 pages | 22 pages (six orders) | 6 pages | — |

Rendered and visually reviewed 11 distinct PDFs / 65 pages, with detailed inspection of captions, child rows, declaration boundaries, signature areas, and order breaks. NAM102 page 1 was also rendered in Poppler to compare with MuPDF. PDF text alone misses the clipping and signature-capacity problems.

**Open defects:**

1. **Unicode rendering portability:** NAM102 preserves the complete field values, but Poppler renders the tested CJK name fields blank and omits extended Latin glyphs. MuPDF can display the CJK names through fallback. The DOCX-derived companion forms preserve the tested names. Embedded/portable appearances need repair and cross-renderer verification.
2. **Long names and fixed PDF fields:** caption first names shrink to about **4.43 pt**. Applicant/child surnames and signature-area printed names clip in MuPDF. The property field's bottom line is also clipped before the continuation starts in its addendum; a start/end marker assertion alone does not establish that every intervening character is legible.
3. **Minor signature capacity:** three signing-age minors still share one minor signature/date line and one clipped printed-name field. No additional signature sheet is generated. Adult, fee-waiver, release, and judicial signature lines remain blank for manual execution.
4. **Repeated-order pagination and numbering:** six Hennepin orders expand to **22 pages**, including footer-only pages **7, 11, 15, and 19**. Findings numbering continues between separate orders. Judicial signature areas remain present, but the packet needs pagination/numbering repair.

**What held up:** lengthy statements and financial explanations wrap over additional pages rather than covering the signature blocks. The application includes its statement/property addendum. All 60 statement section labels are present across the application and its addendum, and all 30 financial explanation items survive. The 3-page fee affidavit keeps its perjury/date/signature block together. Each of the six criminal releases occupies its own page with a clear signature line. No off-page text boxes were flagged by the geometry helper; this does not establish that fixed-field text is uncut.

**Run history:** `.alkiln-artifacts/20261125-014308`: 3 scenarios, 2 failed / 1 passed, 39 steps (32 passed, 2 failed, 5 skipped). Its fee end-marker failure was caused by a hyphenated marker breaking at a line wrap. Replaced it with an unbroken marker and added exact long-name checks. `.alkiln-artifacts/20261125-014649`: 2 scenarios, 1 failed / 1 passed, 29 steps (27 passed, 1 failed, 1 skipped). The corrected declaration marker passes; the long original surname fails as expected. Combining the latest Latin/family cases with the unchanged CJK case leaves **two real name-rendering failures and one text-passing family case with visual defects**. Failed assertions were retained, not weakened or suppressed. The final family fixture includes three minors age 14 or older. The initial family fixture had younger children and is retained as historical evidence.

This is a layout review of these configurations, not court acceptance, all-script Unicode support, or a full accessibility audit. Next: repair NAM102 Unicode/long-field appearances and continuation handling, add minor signature capacity, then fix repeated-order blank pages/numbering and rerun the same cases in both renderers.

## November 24, 2026: local editing reliability

Tested the working changes based on local `main` at `1ab3f6f`. The separate `codex/name-change-validation` branch was inspected locally to exclude its financial validation, child-name/age validation, and county-recalculation work. No commits, pushes, pull requests, or other GitHub actions were performed.

Two reproduced packet-editing bugs were fixed:

- Deleting the first child reused that child's requested name for a remaining child. Requested-name answers now stay with their child when rows move. A newly added child gets fresh requested-name questions. Synchronization also runs when leaving the family review table.
- Removing an applying spouse silently reassigned their felony notice to the next person in the packet. Notice selections now follow the selected person. A removed recipient requires review, with an explanation and a link to edit the offenses; remaining recipients keep their selections.

Verified browser runs against the disposable local Docassemble installation:

| Local artifact directory | Result | Coverage |
| --- | --- | --- |
| `.alkiln-artifacts/editing-20261124-201906` | **4 scenarios / 118 steps passed** | Notice-route changes; family branch removal/restoration; child deletion/addition; two felony notices after spouse removal. |
| `.alkiln-artifacts/editing-20261124-202059` | **7 scenarios / 99 steps passed** | Existing adult-only, three-child, spouse, child-removal, known-address notice, unknown-address publication, and federal-notice cases, using isolated browser cookies/storage. |
| `.alkiln-artifacts/editing-20261124-202651` | **1 scenario / 18 steps passed** | Independent final verification of the recipient-removal warning and updated notices, using isolated browser cookies/storage. |

These are focused runs, not a new execution of every historical scenario. Downloads were regenerated after edits and their PDF text was asserted. The child-removal and spouse-notice failures were reproduced before their fixes; failed HTML, screenshots, and PDFs remain in the ignored local artifact directories. The first notice-edit attempt failed on a test label's apostrophe rendering; correcting the fixture did not require an interview change. See the sanitized [editing investigation report](validation/editing-reliability-results.json) for provenance and retained run outcomes.

**12 Python unit/template tests passed**, including child-row identity and felony-recipient remapping. **10 Node checks passed** for navigation and expiry detection. Scoped DAYamlChecker validation of the question directory reported no issues in default mode; style mode reported **0 errors, 6 warnings, and 7 informational findings**. These scoped checks do not replace the earlier complete template/accessibility audit. On Windows, UTF-8 mode is needed; scanning the repository root also reaches dependency examples in `.venv`, so the final checker input was restricted to the interview's question directory.

### Page-expiry investigation

The displayed expiry message comes from the server rejecting a CSRF security token. The installed ALKiln checks danger alerts, but Docassemble renders this message as a success alert. The project now explicitly fails on that alert rather than allowing the story table to continue and potentially resubmit an answer. A separate synthetic browser probe deliberately submitted an invalid token; it produced the actual expiry alert, and the guard rejected it without resubmission. Its screenshot and HTML are retained locally as `.alkiln-artifacts/expiry-probe.*`.

Browser scenarios now use separate cookies/storage. Sanitized `submission-trace.json` files retain request timing, paths without query strings, and token/cookie fingerprints; they omit raw tokens, cookies, and session URLs. No in-interview `csrf_error` responses were recorded in the four new or seven existing passing scenarios or the independent final warning check. Some server token errors coincide with ALKiln sign-out cleanup after the scenario trace ends. That distinction avoids treating teardown log entries as proof of an interview failure.

**The root cause of the earlier intermittent interview-time expiry is not established and is not marked fixed.** Keep failed artifacts and rerun affected scenarios independently if it recurs. Security checks remain enabled, and input/assertion failures are not ignored or retried. Court/client acceptance, wider editing combinations, and full accessibility review remain open.

## October 4, 2026: historical packet verification

On October 4, 2026, all **27 Name Change scenarios / 265 story steps have passing executions** against localhost. This is the latest result for each scenario across a complete run and focused follow-up, not a claim that the full run had no failures. See [the sanitized execution report](validation/alkiln-results.json) for per-run and per-scenario provenance, commit IDs, fixture hashes, and local artifact locations. The earlier application-only baseline is preserved separately.

- Full run on `3147bc5`: **26 passed / 1 failed**, 265 steps (249 passed, 1 failed, 15 skipped). The known-address parental-notice story encountered “Input not processed because the page expired” on the birth-record choice. Its failed HTML/screenshot remain local. No assertion was ignored or input retried automatically.
- Focused run after final presentation/template fixes, `714fd2f`: **5 passed / 60 steps passed**. It includes the previously failed parental route, the adult core packet, full financial disclosures, Hennepin separate orders, and removal of the fee waiver during review.

Coverage includes per-person age-10 releases, a verified dissolution exception, federal felony notices, first/repeat inmate requests, known/unknown parent addresses, unidentified-parent referral, all implemented fee-waiver branches, family and fee-waiver review edits, and age/residency/no-relief/minor-only referrals. Hennepin's generated PDF is asserted to contain two separate orders for a two-person application.

**Seven unit/template regression tests passed.** They verify the independent child-2/child-3 PDF fields, strict resolution of companion template labels, separate per-person releases/orders, unchanged judicial-section XML, conditional fee-waiver suppression, and the service-affidavit title/name separation.

**All ten automated templates passed inventory and output checks**: the 152-field NAM102 PDF plus nine DOCX templates. Fresh strict renders and LibreOffice conversions produced every required PDF. Samples were visually reviewed for caption placement, checkbox duplication, names, execution blanks, signatures, and pagination. FEE102 uses two pages for the synthetic full-financial example; each sample release and inmate affidavit uses one page. Long real answers may expand. Original PDF raster/mapping evidence is retained and the independent verifier passed again. Official static downloads are source documents, not automated templates.

DAYamlChecker reports **zero errors** in default and style modes. Saved reports retain **13 default warnings** and **24 style warnings**, including inherited court-template structure and remaining wording/translation work. These are review work, not legal acceptance. Source legal declarations and court-only order sections are intentionally preserved.

Earlier exploratory failures identified invalid legacy Word metadata and dictionary access in Docassemble's template rendering. Those were fixed and exercised again. Intermittent localhost page-expiry responses remain a test/reliability investigation item rather than being called resolved. Raw artifacts, synthetic downloads, and LHI session pages are kept outside tracked Git files.

The synthetic LHI adult route and its downloaded packet were inspected; full branch parity, client legal review, county acceptance, full accessibility evaluation, and public deployment are still outstanding. See [PACKET_SCOPE.md](PACKET_SCOPE.md) and [IMPROVEMENTS.md](IMPROVEMENTS.md).


## Parent/child eligibility branch — November 25, 2026

Branch: `codex/parent-child-eligibility`. Initial work began from main `88f9953`; PR #7 was subsequently merged to main `6311d02` and integrated into this branch in `c918fff`. The continuation below supersedes the initially incomplete Docker verification.

- Python/template suite: **26 passed**. Includes parentage routing, mixed-parent groups, county service methods, and certified-mail checklist content.
- Browser navigation/expiry unit checks: **10 passed**.
- Interview/Python checker: **0 errors** (10 warnings, 29 informational findings); checked the question directory and new helper with UTF-8 and network URL checking disabled. The official current Hennepin guide was separately verified online.
- Docker checklist rendering: personal-service and no-other-parent checklists each fit one page; Hennepin plus fee-waiver content uses two pages. All pages were visually reviewed without clipping; current guide/resource links are clickable. Synthetic previews remain in ignored `.alkiln-artifacts/family-layout`.
- Clean full browser run `20261125-135933`: **8 completed scenarios passed**, including adult core output, family removal/restoration, child deletion/addition with per-child authority, removal of a spouse's felony-notice assignment, and guardian/Recognition-of-Parentage/residence/child-relief referrals. The notice editing scenario found a hidden eligibility review control; it was corrected locally to an explicit action link and is awaiting rerun.
- The full run was interrupted while the known-identity referral case was in progress. Docker Desktop's engine stopped responding and returned HTTP 500 errors for container inspection/listing. An earlier attempt also ended when the container exited 137 (OOMKilled reported false). These interrupted runs are not passing full-suite evidence.
- Fixed local test-source synchronization to clear the fixed temporary source directory before extraction; the old overlay retained a document-stress feature from the previous branch. Also guarded viewer cleanup against processes exiting during `/proc` enumeration.

The initially pending Docker checks were completed after the restart and PR #7 integration, as recorded below.

The checklist/download page link the official Hennepin guide Rev 2/26. Raw PDF export was blocked or stalled; the archived 12/24 binary was retained for provenance and disabled in packets. No mailing affidavit or search affidavit is fabricated.


## Parent/child continuation after Docker restart and PR #7 merge — November 25, 2026

PR [#7](https://github.com/LemmaLegalConsulting/docassemble-ApplicationForNameChange/pull/7) passed both GitHub workflows and was merged as `6311d02`. Local main was fast-forwarded and the parent/child branch integrated its Unicode appearances, full-value continuations, minor signature sheets, order numbering/pagination, and runtime dependency installation. The overlap conflicts retained both sets of changes.

**All 55 distinct Docker scenarios have a passing result across the completed full and focused runs.** The recorded sequence is:

| Local Docker run | Passed | Failed at that stage | Follow-up |
| --- | ---: | ---: | --- |
| `20261125-205842` | 50 | 3 | Corrected missing post-referral fee/parentage answers and removed contradictory street-address data from the unknown-address story. |
| `20261125-213721` | 4 | 2 | The three original failures were resolved. Stronger adult-only/mixed-parent tests incorrectly rejected required family-information rows in NAM107; assertions were scoped to included-applicant and requested-relief sections. |
| `20261125-214225` | 2 | 0 | Both recovery stories passed, including actual order and criminal-history-release checks. |

The focused coverage adds two cases beyond the initial 53: an unconfirmed county notice exception that can be corrected to a known-parent notice route, and a mixed-parent referral where one child remains listed without a request while the other child continues. NAM102 and NAM107 retain the listed child in required family facts; inclusion, requested relief, and individual releases omit that child's request. The existing DOB-correction story now supplies the new per-child answers after correcting the age.

All notice-referral screens offer an other-parent-situation edit. Parentage-fact instructions explicitly direct uncertain users to answer No rather than affirm an unconfirmed fact. Cases needing court confirmation remain referrals.

The actual Docker-generated Hennepin checklist was rendered and visually inspected. Standard one-inch side margins and keeping the closing instructions with their resource links eliminated a resource-only second page; the known-address/no-fee sample is **one page**, has clickable current-guide/resource links, and directs eligible children to the included minor signature sheet. The PDF regression rejects footer-only pages. Certified-mail packets omit NAM205, NAM204, and the archived Hennepin supplement.

Final local checks: **29 Python/template tests passed**, **10 navigation/expiry tests passed**, and the package-wide style/interview checker reported **0 errors, 21 warnings, 39 informational findings**. The inherited/document-language warnings remain review items. Docker installation uses the application Python environment with `pypdf==6.21.1` and reportlab installed; a one-time local package ownership issue was repaired before successful API installation.

Raw reports and synthetic downloads remain ignored in `.alkiln-artifacts`; `parent-child-final-summary.json` records the latest passing status for each distinct scenario. These results verify the tested interview/document behavior, not court acceptance of every supported configuration.
