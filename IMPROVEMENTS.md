# Name Change: prioritized review

Updated 2026-11-25 after parent/child eligibility, document-layout integration, and Docker verification. See [PACKET_SCOPE.md](PACKET_SCOPE.md) for generated forms, primary sources, the completed LHI route, and explicit boundaries. Passing tests does not establish court acceptance or complete LHI parity.

## Implemented

The December 1 follow-up replaces the fee-waiver Word adaptation with the official FEE102 six-page PDF (Rev 07/24). Its printed content is preserved; answers, X marks and optional signatures are added. The December 4 native-attachment refactor keeps exactly six court pages and routes capacity limits to correction/self-help guidance, without adding overflow pages.

On November 30, the user chose to keep the tested applicant scope, retain separate court-specified parent-notification paperwork, and improve the existing fee-waiver experience. The interview and printable next steps now explain these paths for people without legal training. Broader applicant categories and automated mailing/search affidavits remain future work. See DECISIONS.md for the wording standard.

Core NAM102/NAM103/NAM107 packet, conditional felony/inmate/parental forms, current fee-waiver content, court instructions, Hennepin individual orders, and a conditional checklist. Added age/residency/no-relief/referral guards, verified dissolution-exception handling, per-person release data, actual parent-search facts, and fee-waiver branching. Confidential FEE102 is excluded from the combined public bundle. Template labels and rendering are checked. LawHelpMN remains linked throughout.

Local editing-reliability work on 2026-11-24 preserves requested names when children are deleted or added and preserves felony-notice selections when the applying family changes. A removed notice recipient requires review instead of silently selecting another person. Browser coverage now exercises notice-route changes, family branch removal/restoration, child deletion/addition, and two felony notices. Tests isolate browser storage, retain sanitized request timing, and fail explicitly on page-expiry alerts. The intermittent interview-time expiry cause is not established; see TEST_RESULTS.md.

Financial/family validation now includes structured household members, expense categories and totals, property values/debts/equity, a sourced annual poverty-guideline comparison with a stale-year fallback, a review for inconsistent monthly/yearly income, complete requested child names, and an editable referral for adults in the minor-child list. Review links expose individual financial sections. New browser tests cover financial edits, contradictory household relationships, child-name/age corrections, and county/district/order recalculation. See DEVELOPMENT.md for the reproducible Docker runner and live browser view.

## December 1 client feedback

The confirmed changes are implemented locally; verification is recorded in TEST_RESULTS.md. The mailing affidavit remains pending its approved template:

- Offer electronic, typed `/s/ Name`, and print-and-sign choices for the appropriate signers.
- Use X marks in application checkboxes. Flatten completed application and FEE102 PDFs, per the December 3 follow-up. Use Helvetica-compatible answer text capped at 10 points and numeric child DOB table cells. Keep requested names and changes consistent between the application and proposed order, including after edits.
- Use full official form titles in app-authored instructions; retain identifiers on official documents.
- Preserve and regression-test Hennepin's February 2026 rules, including county changes.
- Add the mailing affidavit once the client provides the approved template. Keep current guidance in place meanwhile; do not substitute personal-service proof.
- December 10 client feedback: felony packets now include the official blank Affidavit of Service - Combined for the actual server to complete after service. Court confirmation of permitted felony service methods/party labels remains pending. This form does not replace certified-mail parental proof or the Hennepin mailing affidavit.

## Remaining priorities

Manual review on November 30 covered the mobile adult/child/fee path, guardian referral recovery, keyboard interaction, errors, conditional fields, and document review/editing. Local fixes address review-menu and download-button overflow, ambiguous Edit labels, and stale requested-name summaries. See `validation/manual-accessibility-review.json` and TEST_RESULTS.md. Broader screen-reader reading-order and physical-device evaluation remain distinct follow-up work.

1. **P0 — Client/court review of packet content and local acceptance.** Confirm the official FEE102 answer mapping and confidential continuations, Hennepin individual-order treatment, birth-record requests, service requirements, the dissolution exception, and unidentified-parent conditions. Compare representative family/felony/fee-waiver LHI outputs or source ZIPs. Obtain the correct Hennepin mailing affidavit and generate it without fabricating service facts.

2. **P1 — Broader packet configurations.** Add multiple non-applicant parents and overflow rows for more than five children/felonies. NAM102 now has measured-fit continuation pages and individual signature blocks for included minors age 14 or older; broader companion-form capacity still needs review. Decide whether to implement the separate minor-only NAM202 packet and existing-case NAM113/114 workflow. Finish the distinct FEE201 financial interview; currently the official blank form is included for manual completion.

3. **P1 — Remaining financial and family validation.** Documented legal-parent/name-only cases now have per-child checks; guardian/next-of-kin, uncertain parentage, and additional family relief receive referrals. Extend those routes only after court review. Review household and income definitions with the court, including separated spouses, older dependents, variable income, and gross-versus-take-home figures. Keep guideline data current each year. Further notice-route and family re-addition combinations remain in priority 4.

4. **P1 — Broader editing and document review.** Extend the new notice-route, family-removal/re-addition, and two-recipient felony tests to additional combinations. County/district/order recalculation is covered by the financial-validation tests. The 2026-11-25 stress defects have been repaired for the tested extended-Latin/CJK and five-child configurations: embedded appearances, readable numbered continuations, individual minor signature blocks, and independent order numbering without footer-only pages. See TEST_RESULTS.md and validation/document-stress-review.json for baseline and repair evidence. Broader writing systems, extreme companion-form declarations, and additional combinations still need review. Inspect real signature space, pagination, mobile/keyboard navigation, and tagged-PDF reading order. Source Word forms contain inherited layout/headings warnings. Investigate intermittent localhost “page expired” responses observed in fast browser runs; preserve failed artifacts and rerun affected scenarios independently rather than suppressing the error.

5. **P2 — Plain language, accessibility, and translations.** Review remaining generated terminology and substantive birth-record labels against the Assembly Line style guide with client input. Improve template semantics without changing required legal declarations. Confirm public publishing metadata and support/contact text before deployment.

### Parent/child rules implemented and tested locally — November 25, 2026

Per-child parentage, scope and notice checks now support documented legal-parent cases and refer cases requiring confirmation. Hennepin certified-mail instructions use the February 2026 guide; the current official guide is linked instead of distributing the outdated PDF. Remaining court-review objectives include the Hennepin mailing/search affidavits, additional applicant roles and mixed-parent groups, and local acceptance of the combined packet. Docker verification is recorded in TEST_RESULTS.md.
