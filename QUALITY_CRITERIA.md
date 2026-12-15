# Fidelity Acceptance Criteria

## Purpose

Use these criteria to decide whether the editable LaTeX editions approximate the eight original cards in both content and appearance. “Fidelity” means similarity between the rendered pages and the source cards; it is not established merely because the PDF is editable or its diagrams are vector graphics.

The source images are 2000 × 2500 pixels (4:5). Compare each PDF page with its corresponding source image at the same aspect ratio and render size. Treat OCR as a draft transcript that requires human correction before using it as the text reference.

## Exit gates

Every gate must pass on all eight pages. A strong result on one dimension cannot compensate for a failure on another.

### 1. Text completeness and accuracy

- The English edition preserves every source sentence, heading, rule, label, and number. After correcting OCR errors, target no more than 1% word-level difference.
- The Russian edition preserves the meaning, examples, qualifications, labels, and numbers of every source block. Word-for-word matching is not expected for translation.
- Text blocks appear in the same page order. No paragraph, heading, caption, or carry-over between pages is omitted or moved without a source-based reason.
- Word counts alone do not prove textual fidelity.

### 2. Page geometry and composition

- There are eight output pages, mapped one-to-one to the eight source cards, each at 4:5.
- Preserve the source's major regions on each page: title, columns, headings, body text, rules, diagrams, separators, and page carry-overs.
- The center of each major region is within 2% of page width and height from its source position. Its width and height are within 10% of the source region.
- Preserve visible column dividers, margins, and the distribution of white space. Do not accept large blank areas where the source contains text or artwork.

### 3. Typography

- Match the source's hierarchy and treatment of title, section numbers, headings, body text, captions, and rules, including capitalization, italics, bold, small caps, and drop caps where present.
- At the same rendered size, median lowercase letter height, line spacing, and heading scale should be within 10% of the source.
- Choose the typeface by visual comparison of letterforms, stroke weight, and line width. The source JPEGs do not identify the original font, so the exact font family remains unknown unless independently verified.

### 4. Diagram fidelity

- Every diagram retains all labels, nodes, connections, arrow directions, fills, hatching, and meaningful line styles. No source element or relationship may be omitted or invented.
- Preserve the diagram's placement and scale: its bounding box should be within 5% of the source box on each page.
- Diagrams remain vector artwork in the PDF.

### 5. Page density

- Render the source and output at the same dimensions, convert both to grayscale, and measure the fraction of pixels darker than 220 on an 8-bit scale.
- For each page, target ink coverage within 15% relative difference from its source page. This is a supporting metric, not a substitute for visual review; color, hatching, and antialiasing can affect it.
- Check the normalized top and bottom bounds of the content so a page does not end substantially earlier than its source.

### 6. PDF mechanics

- Text is selectable and searchable.
- Diagrams are vector graphics; full-page source images are not embedded as a substitute for reconstruction.
- No text or artwork is clipped, overlapping, or rendered with missing glyphs.

### 7. Final visual review

- Review all eight source/output pairs side by side at the same scale.
- Score the result at least 90/100 overall and at least 85/100 on every page.
- Any critical mismatch—such as missing content, a missing column divider, a materially different title scale, or omitted diagram relationships—is a failure regardless of the total score.

## Current audit (2026-12-15)

This dated snapshot describes the freshly rebuilt `output/pdf/en.pdf` and `output/pdf/ru.pdf` prepared for the G004 release/publication. The score and density checks below are separate from exact geometry, typography, and content-completeness gates; passing one does not imply the others pass.

**Temporary G004 release waiver (2026-12-15):** The user authorized a temporary 82/100 overall and per-page visual-score threshold for this G004 cycle, and explicitly approved publishing the current editions as-is. The restored standing thresholds above remain 90/100 overall and 85/100 per page. The waiver is historical and limited to this release; it does not certify unresolved non-score gates or change future acceptance criteria.

### Gate status

| Gate | Current status | Evidence and limits |
|------|----------------|---------------------|
| 1. Text completeness and accuracy | **Partially verified; full current OCR/word-level audit incomplete.** | PDFs contain searchable text. The English G002 transcription comparison reported 0/2685 word errors before the final localized broadpass changes; that exact count was not recomputed for these final PDFs. The latest Russian P7→P8 carry-over was checked by extraction: the continuation explicitly says not to take a new project while three others await approval. Do not treat this targeted check as a complete bilingual transcript audit. |
| 2. Page geometry and composition | **Not certified; approximate bbox review finds likely failures.** | Both editions have eight 4:5 pages. The independent bbox review was based on approximate G001 map coordinates and identified likely mismatches on P2 (tub), P3 (reinforcing loop), P4 (graphs), P5 (lever), P6 (quick-fix/slack), and P8 (Russian feedback loop). The method is approximate and does not prove exact tolerances, but the strict ±5% geometry gate is not demonstrated and several regions likely fail. |
| 3. Typography | **Not certified.** | A source OCR line-box/output PDF span proxy is not a direct glyph-height measurement. Prior ratios were EN P1 .87 / P2 .98 / P3 .94 / P4 .98 / P5 .98 / P6 1.03 / P7 .98 / P8 .98; RU P1 .92 / P2 .93 / P3 .91 / P4 .93 / P5 .92 / P6 1.05 / P7 .93 / P8 .93. These do not prove the required ±10% glyph-height/spacing match; Georgia’s source-font match remains unverified. |
| 4. Diagram fidelity | **Targeted relationships improved; exact full-region fidelity not certified.** | Final review found the English P4 delay step/curve improved and the Russian P7→P8 carry-over fixed. The approximate bbox review still flags multiple diagrams, especially the larger Russian P8 feedback loop. No claim is made that every diagram’s geometry matches within tolerance. |
| 5. Page density | **Pass, 8/8 pages in both editions.** | Fresh PyMuPDF 1.26.5 renders at 2000×2500 were compared with source cards using 8-bit grayscale ink coverage at `<220`; `abs(output-source)/source` is within ±15% on every page. EN deltas: −9.531%, −12.241%, −14.232%, −12.833%, −14.389%, −10.364%, −12.964%, −12.087%. RU: −6.634%, −11.896%, −10.734%, −10.426%, −14.889%, −9.433%, −14.421%, −4.443%. RU P5 and P7 have little headroom. |
| 6. PDF mechanics | **Pass for measured checks.** | Fresh Tectonic 0.17.0 `--only-cached` builds produce eight 566.93 × 708.66 pt pages each (4:5), searchable text on every page, 18–119 vector drawing objects/page, zero embedded page images, zero U+FFFD replacement characters, and zero extracted text spans outside page bounds. Underfull-box and absolute Georgia font-path reproducibility warnings remain; overlap/clipping was not exhaustively audited. |
| 7. Final visual review | **Passes only the temporary 82/82 G004 score waiver; not the standing thresholds.** | Independent broadpass scorecard: EN pages 84, 82, 84, 82, 82, 83, 86, 84 (mean 83.4); RU 84, 84, 83, 84, 84, 84, 83, 82 (mean 83.5). Every page meets the temporary 82 floor; both means are below the standing 90 requirement. The user explicitly accepted publication as-is despite the documented residual geometry/typography limitations. No critical mismatch was identified by the final visual reviewer, but this does not certify all hard non-score gates. |

### Build and release evidence

Both PDFs were rebuilt from the checked-in TeX using Tectonic 0.17.0 with cached resources; there were no Overfull warnings. Build logs are `/private/tmp/final-release-en-20261215/build.log` and `/private/tmp/final-release-ru-20261215/build.log`. SHA-256: English `2c672bfc5599bcaea2e201a27fa4293250c7461aca7ca9cb4206a2d6b03a4eaf`; Russian `48ddf5c58775f7ee3372557bf4d83964271a5bd7bf434c2c32293b791130adc7`.

**Release decision:** Approved for as-is publication at the user's explicit direction. This records the user's acceptance of known limitations; it is not evidence that the strict geometry, typography, or complete text-comparison gates passed. Re-run the standing acceptance gates before any future fidelity claim or revision.

### Overall finding

Both PDFs are reproducible, eight-page 4:5 files with selectable text and vector artwork; all measured per-page density deltas are within ±15%, and the temporary visual scorecard is at least 82 on every page. The editions do **not** satisfy all original fidelity criteria: exact geometry and typography are not certified, some approximate region comparisons likely fail, and the final text audit was not fully recomputed. Publication is an explicitly user-approved as-is release, not a claim of full criteria compliance.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
