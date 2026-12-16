# Status

_Updated 2026-12-16 · Codex_

## Release

- Prepared the EN iteration-38 and RU iteration-33 PDFs for the user's explicit as-is publication request; strict G006 acceptance remains open.
- Fresh Tectonic 0.17.0 builds of the current TeX sources match the selected candidates in extracted text and 2× raster output on 8/8 pages each. Both PDFs are 8 pages at 4:5.
- Independent scores: EN38 89, 91, 90, 89, 90, 89, 90, 90 (mean 89.75); RU33 89, 89, 89, 89, 90, 89, 90, 90 (mean 89.375). All pages are ≥85, but both means are below the strict 90 target. Review found no critical mismatch, clipping, or overlap; EN P6 geometry measures within tolerance. RU P3 density is −15.17%, narrowly outside the ±15% target.
- This is an as-is exception, not a strict-fidelity pass. Candidate hashes, gate limits, and source-relative density results are recorded in `QUALITY_CRITERIA.md`.

## Strict fidelity work remaining

- [ ] Complete source-aligned geometry checks across all pages; EN P6 has passed its measured diagram-box tolerance, but full coverage remains open.
- [ ] Complete per-page typography/line-pitch/heading-scale checks and the full Russian text/order audit.
- [ ] Resolve the RU P3 page-density miss and meet the standing visual thresholds: at least 90/100 overall and 85/100 on every page, with no critical mismatch.

## Decisions

- Keep both editions as editable LaTeX with vector diagrams and preserve the eight-card, one-page-per-card mapping.
- Do not claim Georgia is the source typeface without independent verification.
- The as-is publication authorization does not waive or satisfy the standing strict-fidelity gates for future acceptance.

## Last change

Prepared EN iteration 38 and RU iteration 33 for the user's as-is publication request. Fresh-build parity passes, but strict fidelity is still not established: both visual means are below 90, RU P3 density is just outside tolerance, and full geometry/typography/text audits remain open. No critical visual mismatch, clipping, or overlap was observed; EN P6's box passes measured tolerance.

## Next session

Start with `STATUS.md` and `QUALITY_CRITERIA.md`. Complete the remaining full geometry, typography, and Russian text/order gates. Rebuild both PDFs after any changes and keep G006 open until all strict criteria pass.
