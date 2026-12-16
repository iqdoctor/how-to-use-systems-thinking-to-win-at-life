# Status

_Updated 2026-12-16 · Codex_

## Release

- Published the EN iteration-27 and RU iteration-23 PDFs with their matching TeX sources under the user's explicit as-is instruction.
- Fresh Tectonic 0.17.0 cached builds match the selected candidates in extracted text and 2× raster output on 8/8 pages. Both PDFs are 8 pages at 4:5.
- This is an exception release, not a strict-fidelity pass. EN P1 scored 78, below the earlier 82/page waiver target; the user explicitly instructed publication as-is after disclosure. See `QUALITY_CRITERIA.md` for the audit and hashes.

## Strict fidelity work remaining

- [ ] Resolve EN P1 iceberg hatch and layer/waterline geometry; rerun the independent visual review.
- [ ] Complete source-aligned major-region geometry checks across all pages and both editions.
- [ ] Complete per-page typography/line-pitch/heading-scale checks and the full Russian text/order audit.
- [ ] Meet the standing visual thresholds: at least 90/100 overall and 85/100 on every page, with no critical mismatch.

## Decisions

- Keep both editions as editable LaTeX with vector diagrams and preserve the eight-card, one-page-per-card mapping.
- Do not claim Georgia is the source typeface without independent verification.
- The as-is publication authorization does not waive or satisfy the standing strict-fidelity gates for future acceptance.

## Last change

Published EN iteration 27 and RU iteration 23. The RU P8 network/stairs geometry was repaired; the EN P5 overlap was cleared. The EN P1 iceberg still has a visible hatch/layer mismatch and scored 78, so the strict objective remains open.

## Next session

Start with `STATUS.md` and `QUALITY_CRITERIA.md`. Fix EN P1 first, then remeasure the full geometry/typography/text gates, rebuild both PDFs, and update the quality record. Do not mark the strict fidelity objective complete until every gate passes.
