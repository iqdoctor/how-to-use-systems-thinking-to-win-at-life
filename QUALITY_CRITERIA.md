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

This snapshot describes the current release artifacts in `output/pdf/en.pdf` and `output/pdf/ru.pdf`, built from the matching checked-in `en.tex` and `ru.tex`. They are the EN iteration-27 and RU iteration-23 candidates. The user explicitly instructed publication of both candidates as-is after being told that approximate diagram-box deviations remained. A fresh independent visual score also found EN P1 below the earlier 82/page waiver threshold; the user’s later as-is publication instruction is recorded as an exception for this release. Neither the 82/82 waiver nor this exception changes the standing strict criteria or proves full fidelity.

**Release-only authorization:** The user previously lowered the release score target to 82 overall and per page, then explicitly said to publish as-is. Current independent scores are EN mean 87.75 with P1=78, and RU mean 88.63 with all pages ≥82. Therefore EN P1 does not meet the numeric 82/page target; publication is by the subsequent explicit as-is instruction, not by claiming that every waiver threshold passed. The standing criteria remain ≥90 overall, ≥85 on every page, and all other gates below.

### Gate status

| Gate | Current status | Evidence and limits |
|------|----------------|---------------------|
| 1. Text completeness and accuracy | **English transcript previously verified; full Russian exact-text equivalence remains uncertified.** | The latest full English transcript audit reported 0/2685 word errors; this release iteration changed layout/artwork, not English wording. Russian semantic/order corrections were made, but a full corrected source-text audit is not claimed. |
| 2. Page geometry and composition | **Not fully certified.** | Both editions have eight 4:5 pages and preserve the one-page-per-card mapping. Full-page major-region center/size checks are incomplete; approximate region-bbox differences remain on multiple pages. EN P5 label order and caption clearance were checked in iteration 27 (2.63 pt between support line and caption). |
| 3. Typography | **Not fully certified.** | Exact per-page glyph height, line pitch, and heading-scale tolerances are not certified across both editions. Georgia is used as a practical substitute; the source typeface remains unknown. |
| 4. Diagram fidelity | **Not fully certified; known EN P1 issue.** | The independent review found EN P1’s iceberg hatch/crosshatch visibly escaping its outline and layer/waterline geometry differing from the source. Its diagram is not within the strict ±5% size / ±2% center gate. RU P8 network and staircase were measured within those tolerances in iteration 23. Other page-level diagram boxes are not fully remeasured at this exact release revision. Diagrams remain vector artwork. |
| 5. Page density | **Pass, 8/8 pages in both editions.** | Fresh 2000×2500 grayscale renders, ink threshold `<220`; relative source deltas: EN −11.93%, −12.39%, −13.99%, −12.91%, −14.26%, −10.38%, −12.86%, −12.38%; RU −6.18%, −7.75%, −14.41%, −11.47%, −9.89%, −11.74%, −12.44%, −5.77%. |
| 6. PDF mechanics | **Pass for measured checks.** | Fresh Tectonic 0.17.0 cached builds produce eight 566.93 × 708.66 pt pages each. Extracted text and 2× raster output match each candidate on 8/8 pages. EN has 18–111 and RU 20–108 vector drawings/page; no embedded page images, replacement glyphs, or text/drawing bounds outside the page. No Overfull or missing-character warnings; Underfull hbox and absolute Georgia font-path warnings remain. |
| 7. Final visual review | **Below both standing strict thresholds; EN P1 also falls below the earlier per-page waiver target.** | Independent same-scale review: EN P1–P8 = 78, 89, 90, 89, 86, 90, 90, 90 (mean 87.75); RU = 88, 89, 89, 88, 88, 89, 88, 90 (mean 88.63). EN P1’s hatch/layer mismatch is the main visible issue. Scores are estimates and do not substitute for the separate geometry, typography, or text gates. |

### Build and release evidence

Fresh root builds used Tectonic 0.17.0 with cached resources. Each build has exact extracted-text and 2× raster parity with its selected candidate on 8/8 pages; both PDFs contain eight 4:5 pages. Candidate SHA-256: EN `e131e471c52b05f171b8bc1963df46047600027444fc7fc95aa8180537575126`; RU `c73257b7415fd87c92fcbcfa679b594085ff9743e950c1419dceb8cf1eb2f604`. Source-relative density and PDF-mechanics results are recorded above.

**Release decision:** Published as-is at the user's explicit instruction, despite the EN P1 score of 78 and known fidelity gaps. This is not a strict-compliance release. Keep G006 strict fidelity work open; do not treat publication or the exception as satisfying the remaining exit gates.

### Overall finding

The selected release pair passes measured page-density and PDF-mechanics checks and has verified fresh-build parity. It does **not** meet the standing visual-score thresholds, the earlier 82/page waiver on EN P1, or every strict geometry/typography/text-fidelity gate. The tracked PDFs are published by explicit user exception; continued strict-fidelity work remains necessary.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
