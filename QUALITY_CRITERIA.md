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

## Current audit (2026-12-16)

This snapshot describes the prepared release pair in `output/pdf/en.pdf` and `output/pdf/ru.pdf`: EN iteration 38 and RU iteration 33, matching the current checked-in TeX sources. The user explicitly selected the RU candidate and requested publication of both PDFs as-is. This is a release exception only; it does not lower, waive, or satisfy the standing strict criteria or complete Ultragoal G006.

**Release authorization and scores:** EN38 independent page scores are 89, 91, 90, 89, 90, 89, 90, 90 (sum 718; mean **89.75**); RU33 scores are 89, 89, 89, 89, 90, 89, 90, 90 (sum 715; mean **89.375**). Every page in both editions scores ≥85, but both edition means remain below the strict ≥90 threshold. Review observed no critical mismatches, clipping, or overlaps. EN P6's source-relative box measures W 0.961/H 1.038 with center delta (−0.0093, −0.0030), within the requested ±5% size and ±2% center tolerances, with no divider collision or out-of-bounds artwork. The standing thresholds remain ≥90 overall and ≥85 on every page, plus all non-score gates below.

### Gate status

| Gate | Current status | Evidence and limits |
|------|----------------|---------------------|
| 1. Text completeness and accuracy | **Not fully certified.** | The English transcript audit previously reported 0/2685 corrected word errors; current EN iteration changes artwork/layout rather than wording, and candidate-to-fresh-build extracted text matches 8/8 pages. Full corrected Russian text/order equivalence remains uncertified. Build parity is not a source-fidelity audit. |
| 2. Page geometry and composition | **Not fully certified.** | Both editions have eight 4:5 pages. Full-page major-region center/size checks remain incomplete; approximate region-bbox differences were found across multiple pages in prior iteration audits. Current visual review covered EN38 P1/P6 and RU33; EN P6's gap-plot box passes its measured tolerance as noted above, but complete major-region geometry coverage across all pages remains open. |
| 3. Typography | **Not fully certified.** | Per-page glyph-height, line-pitch, and heading-scale tolerances are not certified across both editions. Georgia remains a practical substitute; source typeface is unknown. |
| 4. Diagram fidelity | **Not fully certified.** | EN38's revised P1 iceberg and P6 gap plot received current visual review; no critical mismatch was observed, and P6's source-relative box passes the measured tolerance. RU33 P5 label-inclusive geometry was measured within the target; a complete page-by-page diagram audit is not certified. Diagrams remain vector artwork. |
| 5. Page density | **Mixed; one RU page narrowly misses the target.** | Current EN38/RU33 candidates rendered at 2000×2500 and compared in grayscale against source images at the same size, using ink threshold `<220`. Relative deltas: EN −13.32%, −12.66%, −14.00%, −12.91%, −14.54%, −9.61%, −12.90%, −12.65% (8/8 within ±15%); RU −6.19%, −8.85%, **−15.17%**, −11.44%, −10.20%, −11.82%, −12.83%, −5.66% (7/8 within ±15%; P3 exceeds the limit by 0.17 percentage points). This supporting metric does not replace visual review. |
| 6. PDF mechanics | **Pass for measured checks.** | Fresh Tectonic 0.17.0 builds have exact extracted-text and 2× raster parity with EN38/RU33 on 8/8 pages. Each PDF has eight 566.93 × 708.66 pt pages; PyMuPDF reports no embedded page images, 18–111 vector drawings/page in EN and 20–108 in RU, no replacement glyphs, and no text/drawing bounding boxes outside the page. Underfull hbox and absolute Georgia font-path warnings remain. |
| 7. Final visual review | **Strict acceptance not established.** | EN38's independent mean is 89.75 and RU33's is 89.375; all pages score ≥85, but both means miss the strict ≥90 target. Review observed no critical mismatch, clipping, or overlap. Scores do not substitute for the remaining geometry, typography, and text gates. |

### Build and release evidence

Fresh root builds used Tectonic 0.17.0 with cached resources. Each current-source build has exact extracted-text and 2× raster parity with its selected candidate on 8/8 pages; both PDFs contain eight 4:5 pages. Candidate SHA-256: EN38 `cd1476ed0fc06d5d63962028271945fdb8545c066a653bc5cf2a56416264ef23`; RU33 `e7678b81899aea024daecd647c2363ff229407a64c8b3f7ead3c9bff54274394`. Fresh Tectonic output file hashes can differ from selected candidates while per-page extracted text and raster output are identical. The build warnings and source-relative density results are described above.

**Release decision:** The user selected this pair for as-is publication despite incomplete strict review. The release is not a strict-compliance pass. Keep G006 open; do not treat publication or this exception as satisfying its remaining exit gates.

### Overall finding

EN38/RU33 pass measured page-count, page-size, selectable-text, vector-artwork, and fresh-build parity checks. RU33 page density narrowly fails on P3; both editions' visual reviews are complete with all pages ≥85, but their means (EN 89.75; RU 89.375) are below 90. EN P6's measured diagram box passes tolerance. Text, geometry, typography, and full diagram fidelity remain incompletely certified. This as-is release exception does not meet or waive the standing strict criteria.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
