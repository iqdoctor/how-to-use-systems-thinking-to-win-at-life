# Status

_Updated 2026-12-15 · Codex_

## Test

- [ ] Visual fidelity review: compare every page of `output/pdf/en.pdf` and `output/pdf/ru.pdf` with the matching card in `source/images/` at the same 4:5 scale. Score each page and the full edition against `QUALITY_CRITERIA.md`; record misses and iterate until each page is at least 85/100 and the edition reaches 90/100. _(Implement QUALITY_CRITERIA.md · close-session · 2026-12-15)_

## Unblock

Nothing.

## Pending

- Complete the visual fidelity review and address remaining gaps in typography, composition, diagram detail, and page density. The recent edits improve title/heading scale and repair two Russian diagrams, but do not establish that the criteria pass. _(Implement QUALITY_CRITERIA.md · close-session · 2026-12-15)_

## Decisions

- Keep both editions as editable LaTeX with vector diagrams and preserve the eight-card, one-page-per-card mapping.
- Do not claim Georgia is the source typeface without independent verification; compare rendered appearance as required by `QUALITY_CRITERIA.md`.

## Last change

Adjusted title and hierarchy sizing in both editions, enlarged rule and sketch labels, corrected Russian heap/system artwork, and restored the card-debt node in the Russian savings diagram. Rebuilt both PDFs; each has eight pages at 4:5.

## Next session

Start with `STATUS.md` and `QUALITY_CRITERIA.md`. Render source and PDF pages at equal scale, review all eight pairs, record per-page scores and concrete mismatches, then revise and rebuild both editions. Do not mark the fidelity gates passed until the visual review is documented.
