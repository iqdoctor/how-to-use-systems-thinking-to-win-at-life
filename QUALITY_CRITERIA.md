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

This snapshot describes the current release artifacts in `output/pdf/en.pdf` and `output/pdf/ru.pdf`. Both artifacts match fresh Tectonic 0.17.0 cached builds from the current `en.tex` and `ru.tex` in extracted text and raster output (8/8 pages each). The RU artifact is the iteration-7 candidate; the EN PDF was unchanged during this iteration-7 RU refresh and is the current iteration-4 candidate. This publication replaces the prior iteration-1 release artifacts. The evidence below distinguishes the user's release waiver from the standing strict gates.

**Temporary release-only waiver (2026-12-15):** The user authorized an 82/100 overall and per-page visual-score threshold for this publication and approved publishing both PDFs as-is. The standing criteria remain ≥90/100 overall and ≥85/100 on every page. The waiver applies only to this release; it does not change those criteria or certify any unresolved strict gate.

### Gate status

| Gate | Current status | Evidence and limits |
|------|----------------|---------------------|
| 1. Text completeness and accuracy | **English transcript verified; Russian exact-text equivalence not certified.** | The English transcript comparison is 0/2685 word errors. Russian semantic/order issues were reviewed and targeted corrections made, but full Russian text-level exactness is not claimed. |
| 2. Page geometry and composition | **Not fully certified.** | Both editions have eight 4:5 pages. Divider geometry passes on P2–P8 (source x=.500, y=.0804–.9628; PDF x=.500, y=.080–.964); P1 divider is close (source y=.3284–.9628; PDF .320–.952). Approximate OCR content-bottom gaps remain: EN P5 left .085 and P8 left .102; RU P1 .082, P2 .103, P3 .111 left/.197 right, and P6 .193 left. These bounds are approximate. |
| 3. Typography | **Not fully certified.** | Iteration-7 adjusted RU P1/P4/P8 leading toward the ±10% pitch band; P7 RU conclusion pitch passes (.97× source), but its measured glyph-box height remains about +19% and center-y −3.05%. Exact glyph, line-spacing, and typeface tolerances are not certified across all pages. |
| 4. Diagram fidelity | **Clipping gate passes; exact full-region fidelity remains uncertified.** | All measured text and drawing bounds stay within page edges; the P6/P8 hatch overflow was fixed. Latest geometry review: RU P5 section-11 box is within the specified center/size tolerance; EN P5 height is −19.9% versus source. P7 workflow union estimates: RU x +5.85%, y −5.5%, width +11%, height −34.8%; EN x-center +6%, width +24.5%. These P7 measurements are translation-sensitive/approximate. P8 literal stair-label boxes miss dimensions (EN height +28.6%; RU width −16.9%, height +39.6%); full diagram ROI geometry is unverified. Latest visual review found no critical mismatch, clipping, or overlap. |
| 5. Page density | **Pass, 8/8 pages in both editions.** | Fresh 2000×2500 grayscale renders were compared with source cards using ink threshold `<220`; relative deltas are within ±15% on every page. EN: −9.54%, −12.47%, −14.22%, −12.91%, −14.10%, −10.40%, −12.99%, −12.03%. RU: −2.10%, −12.28%, −14.63%, −11.48%, −14.03%, −11.75%, −10.35%, −4.56%. |
| 6. PDF mechanics | **Pass for measured checks.** | Fresh Tectonic 0.17.0 `--only-cached` builds produce eight 566.93 × 708.66 pt pages each (4:5). Every page has searchable text; EN has 18–111 and RU 20–108 vector drawing objects/page; there are no embedded page images, replacement glyphs, or text/drawing bounds outside the page. Output text and raster match fresh builds 8/8 pages. No Overfull warnings; some Underfull warnings remain. |
| 7. Final visual review | **Meets the temporary release waiver; RU remains below the standing overall score.** | Independent score estimates: EN pages 94, 91, 92, 90, 91, 92, 91, 90 (mean 91.375); RU 91, 90, 90, 89, 88, 89, 90, 91 (mean 89.75). Every page is ≥85 and ≥82. EN meets the standing estimated score threshold; RU mean does not. These estimates do not certify geometry, typography, or text-level Russian exactness. |

### Build and release evidence

Current outputs were rebuilt from the current TeX sources with Tectonic 0.17.0 using cached resources. Extracted text and raster output match the checked-in PDFs 8/8 pages for each edition. No Overfull warnings were reported; some Underfull warnings remain. SHA-256: English `2b18c51b06f22ca2f2bca7f7e95e4ebad5cf3b188f5bdb453ede81754f21c043`; Russian `433af06661f31cee0723294700446a86b5bb0cf95bf9d152e492f46e779081e3`.

**Release decision:** The user-approved 82/82 waiver permits this as-is publication. The waiver does not alter the standing ≥90 overall / ≥85 per-page score gates or any hard geometry, typography, clipping, or text-completeness criterion. This release is not certified as fully strict-compliant.

### Overall finding

Both current PDFs meet the temporary visual-score waiver, per-page density bounds, 8-page 4:5 format, and measured PDF mechanics/clipping checks. The strict fidelity cycle remains open: RU mean visual score is below 90; exact geometry and typography are not fully certified; approximate lower-content gaps and specific diagram-region deviations remain; and full Russian exact-text equivalence is not claimed. Publication is the user's explicit waiver-approved release, not evidence that all standing criteria have passed.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
