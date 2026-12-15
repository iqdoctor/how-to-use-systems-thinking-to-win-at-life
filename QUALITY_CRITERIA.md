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

This dated snapshot describes the local iteration 1 release candidate in `output/pdf/en.pdf` and `output/pdf/ru.pdf`. A fresh cached Tectonic rebuild was checked against these PDFs; extracted text and 144 dpi raster output are identical, although PDF creation timestamps differ. Score and density checks are separate from exact geometry, typography, and content-completeness gates; passing one does not imply the others pass.

**Temporary release waiver (2026-12-15):** The user authorized a temporary 82/100 overall and per-page visual-score threshold for this release and explicitly approved publishing the editions as-is. The standing thresholds above remain 90/100 overall and 85/100 per page. This waiver is limited to this release; it does not certify unresolved non-score gates or change future acceptance criteria.

### Gate status

| Gate | Current status | Evidence and limits |
|------|----------------|---------------------|
| 1. Text completeness and accuracy | **English transcript verified; full Russian audit incomplete.** | The exact English transcript comparison is 0/2685 word errors. Russian semantic and page-order review is not complete; the recent P6→P7 carry-over was repaired, but that targeted correction is not a complete Russian transcript audit. |
| 2. Page geometry and composition | **Not certified.** | Both editions have eight 4:5 pages. Approximate lower-content-bound gaps remain on EN P3/P5/P6/P8 and RU P1/P2/P3/P5/P6; RU P7 was improved. The current review did not certify exact source-to-output geometry tolerances (including the strict ±5% gate). |
| 3. Typography | **Not certified.** | The source glyph-height proxy indicates materially smaller Russian type: EN ratios (source/output) by page are .884, .952, .951, .952, .952, 1.000, .988, .988; RU ratios are .842, .738, .866, .857, .810, .878, .795, .854. This proxy is indicative, not a direct lower-case glyph-height or spacing measurement. Exact typography tolerances and the source-font match remain unverified. |
| 4. Diagram fidelity | **Targeted repairs reviewed; exact full-region fidelity not certified.** | The iteration addressed the listed EN P3/P4/P5 and RU P3/P8 placements and related overlaps. The latest visual reviewer saw no critical visual mismatch, clipping, or overlap; minor RU small text/labels and EN P8 lower-left near the bottom remain observations. No claim is made that every diagram’s geometry matches within tolerance. |
| 5. Page density | **Pass, 8/8 pages in both editions.** | Fresh PyMuPDF renders at 2000×2500 were compared with source cards using 8-bit grayscale ink coverage at `<220`; `abs(output-source)/source` is within ±15% on every page. EN deltas: −9.531%, −12.241%, −14.187%, −12.887%, −14.074%, −10.364%, −12.964%, −12.087%. RU: −6.634%, −11.896%, −10.800%, −10.426%, −14.889%, −9.433%, −14.231%, −4.559%. RU P5 and P7 have little headroom. |
| 6. PDF mechanics | **Pass for measured checks.** | Fresh Tectonic 0.17.0 `--only-cached` builds produce eight 566.93 × 708.66 pt pages each (4:5), searchable text on every page, 18–119 vector drawing objects/page, zero embedded page images, zero U+FFFD replacement characters, and zero extracted text spans outside page bounds. Rebuilt PDFs have the same extracted text and pixel-identical raster at 144 dpi; creation timestamps differ. `git diff --check` passes. |
| 7. Final visual review | **Meets the temporary release waiver; does not fully meet standing score criteria.** | Independent iteration 1 scorecard: EN pages 94, 91, 92, 89, 91, 92, 91, 90 (mean 91.25); RU 92, 90, 88, 87, 89, 88, 87, 88 (mean 88.625). The estimated scores meet the temporary 82/82 waiver. EN meets the standing score thresholds; RU mean is below the standing 90 overall threshold, although all page scores exceed 85. The user explicitly accepted publication as-is. The reviewer saw no critical visual mismatch, clipping, or overlap; this does not certify exact geometry, typography, or all hard non-score gates. |

### Build and release evidence

Both PDFs were freshly rebuilt from the checked-in TeX using Tectonic 0.17.0 with cached resources; no Overfull warnings were reported. Build logs are `/private/tmp/strict-gate-iteration1/en/build.log` and `/private/tmp/strict-gate-iteration1/ru/build.log`. SHA-256 of the checked-in candidates: English `0f6e22260c4edb0ab9176c43a1416b186e7fd4b73821522a6e5fdcdcd6e69a33`; Russian `8cbe11a623d864e3c34f97bc90b08ab6ca7bc4ee9419258c5ad2a132a1f72aea`.

**Release decision:** Approved for as-is publication at the user's explicit direction. This records the user's acceptance of known limitations; it is not evidence that the strict geometry, typography, or complete text-comparison gates passed. Re-run the standing acceptance gates before any future fidelity claim or revision.

### Overall finding

Both PDFs are eight-page 4:5 files with selectable text and vector artwork; all measured per-page density deltas are within ±15%, the English transcript comparison is 0/2685 word errors, and every estimated visual score meets the temporary 82 floor. The editions do **not** have a full strict-compliance certification: the estimated Russian overall score is below 90, exact geometry and typography remain uncertified, approximate bottom-content gaps remain, and the Russian text audit is incomplete. Publication is an explicitly user-approved as-is release, not a claim of full criteria compliance.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
