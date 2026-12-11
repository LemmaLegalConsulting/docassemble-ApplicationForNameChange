# Development setup

Working repo: https://github.com/LemmaLegalConsulting/docassemble-ApplicationForNameChange
Original (`upstream`): https://github.com/AmandaSauber/docassemble-ApplicationForNameChange
Use a development branch from current `main`. The local Docker setup below serves the interview at `http://localhost:8089` and a read-only view of the actual automated browser at `http://127.0.0.1:8090/`. Use synthetic data.

## Static and template checks

```sh
uv venv .venv
uv pip install --python .venv/bin/python -r requirements-dev.txt
.venv/bin/dayamlchecker --style docassemble/ApplicationForNameChange/data/questions
.venv/bin/python -m unittest discover -s tests -p 'test_*.py'
```

DAYamlChecker is pinned to source commit `5676a949ebca269325eb0d8bf0abad52eda4aa61` (source version 1.7.0). URL and accessibility checks stay enabled. Errors fail CI; warnings remain review work. GitHub Actions also runs template regression tests. Use `uv run --no-project --with-requirements requirements-dev.txt ...` if running tools without installing this interview's runtime dependencies.

## Run and watch the interview in local Docker

The existing development container is `namechange-test`. Installation and testing are separate: finish package installation before starting browser suites. The helper uploads tracked and non-ignored new files, checks the installation result, restarts the web workers, waits for server health, and copies the same checkout into the container for testing.

From PowerShell, with the development requirements installed:

```powershell
$env:PYTHONUTF8 = '1'
$env:DOCASSEMBLE_DEVELOPER_API_KEY = 'abcd1234abcd1234abcd5678abdc5678'
.venv\Scripts\python.exe tests/install_local_docker.py
.venv\Scripts\python.exe tests/run_local_docker.py --tags '@validation'
# Run all features, including existing regressions:
.venv\Scripts\python.exe tests/run_local_docker.py
```

The key above belongs only to the disposable synthetic-data container. For another local server, set its key in that environment variable and pass `--server-url` and `--container` to the installer. Never commit real API keys.

Open `http://127.0.0.1:8090/` to watch the tests. The viewer attaches read-only to the actual test browser, preserves its viewport, shows the active scenario, and retains the last image and final result. Reports, screenshots, downloaded documents, and console logs are saved under ignored `.alkiln-artifacts/`. The runner returns a nonzero exit code for failed tests. Use `tests/install_local_docker.py --sync-only` after changing only test files; application changes require installation.

For an independent manual session, open `http://localhost:8089/interview?i=docassemble.ApplicationForNameChange:data/questions/Application_for_name_change.yml&new_session=1`.

### Create the container on a new development machine

Docker Desktop must be running. The setup needs several GB of disk space. From the repository root:

```powershell
New-Item -ItemType Directory -Force .alkiln-artifacts/config | Out-Null
Copy-Item .github/local-docker-config.yml .alkiln-artifacts/config/config.yml
$localConfig = (Resolve-Path .alkiln-artifacts/config).Path
$env:DA_ADMIN_EMAIL = 'admin@example.com'
$env:DA_ADMIN_PASSWORD = 'synthetic-test-password'
$env:DA_ADMIN_API_KEY = 'abcd1234abcd1234abcd5678abdc5678'
docker run --name namechange-test -d --memory=4gb -p 127.0.0.1:8089:80 --env DA_ADMIN_EMAIL --env DA_ADMIN_PASSWORD --env DA_ADMIN_API_KEY --env DA_CONFIG=/tmp/config/config.yml --mount "type=bind,source=$localConfig,target=/tmp/config" jhpyle/docassemble:1.10.7@sha256:c0b0a707a6cd2149d5777ee83af1ea1de544210e597371eac93e67a1503c395c
```

Wait for `http://localhost:8089/health_check?ready=1` to return HTTP 200. Initial startup can take several minutes. Install the Node 22 binary from the official Node image, and the same pinned ALKiln used by CI:

```powershell
docker create --name namechange-node22 node:22-bookworm-slim
docker cp namechange-node22:/usr/local/bin/node .alkiln-artifacts/node22-linux
docker exec namechange-test mkdir -p /tmp/node22
docker cp .alkiln-artifacts/node22-linux namechange-test:/tmp/node22/node
docker rm namechange-node22
docker exec -e PATH=/tmp/node22:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin -e PUPPETEER_SKIP_DOWNLOAD=true namechange-test npm install --install-strategy=nested --prefix /tmp/alkiln @suffolklitlab/alkiln@5.17.1
```

The pinned docassemble image provides Chrome and `pdftotext`; the runner uses that Chrome explicitly. The container's `preloaded modules` setting registers AssemblyLine's custom BirthDate datatype. The package uses the standard-library docassemble namespace rather than `pkg_resources`.

## ALKiln story tables

Fixtures: all `docassemble/ApplicationForNameChange/data/sources/*.feature` files. They remain in Git for development and are excluded from both installation archives.
Narratives and expected behavior: [TEST_SCENARIOS.md](TEST_SCENARIOS.md).

```sh
python tests/run_local_docker.py
python tests/run_local_docker.py --tags '@editing_reliability'
```

The local Docker wrapper and GitHub workflow both use `tests/run_alkiln_ci.py` as the shared Cucumber runner. The wrapper supplies the current branch and Docker environment; CI supplies its own environment. Set `DOCASSEMBLE_DEVELOPER_API_KEY` as described above. Install the package first. Reports, screenshots and synthetic downloads remain under ignored `.alkiln-artifacts/`. The legacy runner with fixed branch/server settings is removed.

Tested ALKiln checkout: `d7e4f42aa8a828013a8a229067697decf1322e5f`. `tests/steps.cjs` contains PDF assertions and narrow compatibility fixes for current Docassemble: button containers are divs, checkbox state is read from the native input, and Resume may change the question without changing the URL. Read-only error queries retry briefly if navigation replaces the DOM; input actions and assertion failures are never ignored. It also stops promptly on AssemblyLine's custom error screen. These are test-harness changes, not suppressed application failures. Reassess them when upgrading ALKiln.

## Template audit and decisions

`validation/template-labels.json` records the current labels and control tags. `validation/template-verification.json` records strict synthetic rendering and PDF checks. The workspace `scripts/audit_current_templates.py` refreshes the label inventory. The package `scripts/render_packet_examples.py` renders all current companion DOCX templates with strict synthetic data and checks LibreOffice PDF conversion. Unit tests check the NAM102 PDF mappings. The workspace `scripts/verify_templates.py ApplicationForNameChange` also checks the original PDF appearance and all DOCX templates using the expanded packet context. Early one-time migration scripts are historical and should not be rerun against the edited templates.

Offer print-and-sign, typed `/s/` signatures, and drawn electronic signatures on the application, criminal-history releases, fee affidavit, and inmate affidavit. Each person signs for themselves after reviewing the drafts. Re-signing is required after changes to reviewed document content. Keep post-filing attestations, service proofs, initials, and witness/notarial/judicial signatures manual. Final application and FEE102 downloads are flattened; editable previews remain internal. Added answers use Helvetica-compatible Liberation Sans at a fixed 10 points, with Noto Sans SC for supported CJK names. A font-coverage check stops unsupported combinations. Child DOB table cells use MM/DD/YYYY. Signature appearance fields belong to the original signature page. Record substantive choices and sources in [DECISIONS.md](DECISIONS.md); keep the remaining release decisions in [IMPROVEMENTS.md](IMPROVEMENTS.md).

Build the labeled court templates with `scripts/build_packet_templates.py` (LibreOffice required for archived legacy Word sources) and the app-authored checklist with `scripts/build_fee_templates.py`. Build the official FEE102 answer fields with `python -m scripts.build_official_fee102`. Its interview bindings are maintained directly in `fee_waiver_pdf.yml`; the builder does not overwrite them. Originals and retrieval hashes are archived under `reference/court-originals/`. Run template regressions after rebuilding.

Use `python scripts/summarize_alkiln.py ARTIFACT_DIR APPLICATION_COMMIT [ARTIFACT_DIR APPLICATION_COMMIT ...] --output REPORT.json` to summarize ordered runs. It discovers scenarios across all feature files, reports missing coverage for focused runs, uses each scenario's newest result, and omits session URLs and step arguments. Add `--require-full-suite` when full coverage is required. No branch, result, date or retained failure is hard-coded.

## Editing reliability and expiry investigation

Run the targeted story tables against an installed copy of this checkout:

```sh
python tests/run_local_docker.py --tags '@editing_reliability'
node --test tests/navigation.test.cjs tests/page_expiry.test.cjs
```

Project hooks must load after ALKiln's hooks, as the shared runner arranges. Each scenario has an isolated browser context. The preceding context closes only after ALKiln has saved artifacts and completed its cleanup. Repeated downloads are archived before downloading the regenerated file; assertions inspect the fresh PDF.

The project treats Docassemble's success-styled “Input not processed because the page expired” alert as a failure. Do not dismiss it, resubmit automatically, or weaken the security-token checks. Preserve failed artifacts and rerun the affected scenario independently. `submission-trace.json` records step-time request paths and timing plus token/cookie fingerprints; query strings, cookies, and raw tokens are omitted. The trace ends before ALKiln's sign-out cleanup; examine server logs separately for teardown errors.

On Windows, set `PYTHONUTF8=1` before running DAYamlChecker. Restrict its input to the question directory so it does not recursively inspect examples in `.venv` or ignored browser artifacts. URL and accessibility checks remain enabled.

## Financial validation maintenance

`docassemble/ApplicationForNameChange/data/sources/poverty_guidelines.json` contains dated, sourced HHS figures for the contiguous states. Add each new year's one-person amount and additional-person increment, verify the published 125% table, and extend the boundary tests in `tests/test_financial_validation.py`. An unknown year falls back to asking the user to check the current court guideline; it does not reuse an older year's figure.

The official FEE102 distinguishes income **less than** 125% from income **more than** it. At the exact boundary the interview collects the remaining financial details and leaves both comparison boxes unchecked, with a labeled explanation and a direction to confirm completion with court staff. It does not change the official wording to include equality. An unknown-year manual comparison of “not below” also leaves the more-than box blank until the comparison is established. The court makes the decision. Household size is the applicant plus structured household entries. Other household income is monthly take-home pay, while the separate yearly total is before deductions; those figures must not be treated as interchangeable.


## Document stress and layout checks

Run `tests/run_local_docker.py --tags '@document_stress'` after installing the checkout. The cases check CJK names through native filling and space guidance for long statements, financial explanations, and requests needing multiple minor signatures. No overflow or additional signature pages are generated.

`requirements-runtime.txt` lists pypdf, used for signing fingerprints and reading draft answers during capacity checks. ReportLab is a development dependency for template and test utilities. The local installer installs runtime requirements in the Docassemble virtual environment and restarts workers. `--sync-only` copies test sources; it does not update the installed interview.

For visual QA, use `scripts/review_stress_pdfs.py` and inspect the PNGs as well as PDF text: stored field values alone do not prove that text prints correctly. Cross-render final applications with Docker's `pdftoppm`; verify text and X marks in the flattened page content. Rebuild the order from originals with `scripts/build_packet_templates.py`, which applies `scripts/order_layout.py` after labeling.

## Client signature and county regression checks

After installing the local checkout, run `tests/run_local_docker.py --tags '@client_signatures or @county_edit or @document_stress'`. The signing tests use fictional pointer strokes and check placement on application page 6, independent spouse/minor signatures, fresh unsigned-draft review after edits, and clearing signatures when switching to print. Signature-changing links use explicit reset/re-ask actions. Keep the source PDF's drawn-image widgets associated with page 6; Docassemble's native final attachment rendering flattens completed answers and signatures.

The former `fee_waiver_affidavit.docx` adaptation is removed. `ALDocument` fills `data/templates/FEE102.pdf` using native YAML attachments and preserves exactly six court pages. No overflow or supplemental signature pages are generated. YAML checks capacity before final downloads; answers that cannot fit receive correction/self-help guidance instead of being shortened. Do not rebuild it as a Word adaptation. When the court changes the revision, review the field geometry before rebuilding.


## Native PDF attachments — December 4, 2026

`NameChangeApplication`, `OfficialFeeWaiver`, `document_layout.py`, and `pdf_layout.py` have been removed. The two documents use ordinary `ALDocument` objects, `pdftk: true`, `rendering font`, and `editable: i != 'final'` in YAML. `native_documents.yml` performs input-capacity checks; it never writes or alters a PDF. The direct-binding cleanup removes `fee_waiver.py`, `fee_pdf_data`, and `fee_pdf_values`: official fee fields refer directly to interview answers. The subsequent native-people migration also removes `editing.py`, `signing.py`, `validation.py`, and `family_eligibility.py`.

Run `python -m scripts.configure_native_pdf_templates` after changing template fields to refresh fixed 10-point Helvetica styles, 14-point single-line heights, X checkbox artwork, and the field geometry/font-coverage JSON. This is a build-time utility, not an installed interview renderer. Keep the editable PDF sources. Native Docassemble handles final flattening and drawn signature placement. The original application has one minor signature area; requests needing more receive self-help guidance. The original court text and judicial areas remain unchanged.

`tests/test_native_documents.py` exercises the actual Docassemble engine inside Docker, including flat six-page outputs, all five DOB cells, Unicode, X marks, native drawn signatures, and editable internal previews. `tests/pdf_assertions.py` reads visible text and checkbox pixels, independent of custom metadata. Run it with the container's application Python as part of unittest discovery. The ordinary host suite skips native-only engine tests; use Docker for those results.

## Interview logic and remaining development scripts — December 4, 2026

All application-specific interview logic is now maintained in YAML. There are no runtime helper modules under the application package. The two `__init__.py` files provide the Docassemble namespace. Package settings in `pyproject.toml` exclude development and test scripts from the installed wheel.

Children remain an `ALPeopleList`. Each member owns `requested_first`, `requested_middle`, and `requested_last`, gathered with one generic `ALIndividual` question. Review links and the existing PDF fields reference those attributes directly. The court PDF's original numbered field identifiers remain unchanged. No UUIDs, numbered interview-answer fields, or row-remapping helper are required.

Felony notices use native `object_radio` choices storing the selected person. Reordering people preserves the reference. If that person is no longer applying, the YAML undefines that notice's person and requires review instead of selecting another row. County-confirmation context also uses the actual included people.

Money inputs use native `datatype: currency` with native nonnegative input constraints; `currency()` formats displays. Totals and comparisons use `Decimal` expressions directly in the flow to retain the tested cent rounding. There is no custom money datatype or validation module. Guideline lookup, name validation, and signature resets are also in YAML.

The reviewed-document signature check is a YAML code block. It hashes visible draft text and actual field values, ignoring metadata. PDF readers, pages and fields exist only inside comprehension scopes; only the string digest is retained. This preserves saved interview state and the requirement to sign again after substantive document changes.

Existing per-child requested-name tuples are copied once to the child's new attributes, then removed. Previous integer notice selections are asked again through the object selector; their former row numbers are not used to guess a person.

| Development script | Used for |
| --- | --- |
| `scripts/build_packet_templates.py` | Rebuilding companion Word templates from archived court originals. |
| `scripts/order_layout.py` | Called by the packet builder to preserve numbering and page breaks in repeated orders. |
| `scripts/update_signature_templates.py` | Called by the packet builder to preserve optional signatures and unsigned previews on rebuilt forms. It is not an unused migration. |
| `scripts/build_fee_templates.py` | Rebuilding the app-authored printable next-steps guide. |
| `scripts/build_official_fee102.py` | Adding static fillable fields to the official fee PDF. Interview bindings remain in YAML. |
| `scripts/configure_native_pdf_templates.py` | Setting source-template fonts, field heights and X artwork, and refreshing geometry/font-coverage resources. Never runs during an interview. |
| `scripts/render_packet_examples.py` | Rendering fictional companion-form examples for visual review. |
| `scripts/review_stress_pdfs.py` | Rendering downloaded PDFs and flagging layout issues for visual review. |
| `scripts/summarize_alkiln.py` | Producing sanitized test summaries with explicit full or focused coverage. |

The Python files under `tests/` are regression checks and local/CI test runners. They are development tools, not interview dependencies. All remaining build helpers have a caller or a documented maintenance command; no file was removed merely because it is written in Python.


## Local regression checks

Tests execute the actual YAML rules, validation code, currency calculations and signature-check expression. Docker integration also exercises the real ALPeopleList through deletion, readdition and saved-state restoration. Browser stories use native child attributes and object-valued notice selections. Keep family-edit, recipient-removal, signature-edit, currency and referral-recovery stories passing when changing this flow.


## Lean distribution and retained local artifacts — December 7, 2026

`pyproject.toml` owns package settings. Version comes from the existing package `__version__` (1.0). Both legacy setup files are removed: Docassemble 1.10.7 reads pyproject.toml directly when setup.py is absent; a settings-free setup.py takes precedence and prevents package-name detection during API uploads. Explicit asset rules exclude feature stories, test fixtures, maintenance tools and QA reports from the wheel and source distribution. `tests/fixtures/FEE102-fields.json` is build/test metadata, not an interview resource. The fee builder writes it there.

Only the active Liberation Sans and Noto Sans SC font files and their licenses remain. The unused DejaVu and Droid files/licenses are removed. The obsolete December 2024 Hennepin guide remains in reference/court-originals for provenance; its disabled object, bundle wiring and installed duplicate are removed. Current February 2026 instructions and county rules are unchanged.

The legacy test runner is removed; the Docker wrapper and CI share one runner. The summary tool handles current full or focused runs and exposes incomplete coverage. Older timestamped test runs and generated debugging folders were pruned after checking their resolved paths. The latest two December 4 passing runs, client-review deliverables, output files and the current cleanup/test reports are retained. Sanitized historical records in validation remain, although older raw artifact paths may no longer exist.

The isolated GitHub server action installs docassemblecli 0.0.25. Its temporary-file uploads require Requests 2.32.5; `.github/alkiln-installer-constraints.txt` is applied only to that action's installer environment. Requests 2.34.2 fails before sending the package. Keep this tooling constraint separate from interview dependencies. Both workflows run on PR updates and main pushes; working-branch pushes do not create duplicate runs.
