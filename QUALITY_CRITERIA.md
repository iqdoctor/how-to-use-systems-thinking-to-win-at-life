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

## Current baseline

The current PDFs pass the page-count, 4:5 format, selectable-text, and vector-diagram checks. They do not yet pass visual fidelity review.

In a same-size 1.5× grayscale comparison using the threshold above, median source ink coverage is 10.05%, versus 5.57% for the English PDF and 5.94% for the Russian PDF. The comparison is a density proxy, but the side-by-side pages also show visibly smaller title and body typography, missing source composition details, simplified diagrams, and excess white space. The LaTeX sources select Georgia without evidence that it matches the source; the source typography needs to be matched by rendered appearance.

## Source and deliverables

- Source post: <https://x.com/BookNoteApp/status/2132106701067411949>
- Source cards: `source/images/`
- OCR transcript and bounding boxes: `source/ocr.txt`
- English PDF and LaTeX: `output/pdf/en.pdf`, `en.tex`
- Russian PDF and LaTeX: `output/pdf/ru.pdf`, `ru.tex`
