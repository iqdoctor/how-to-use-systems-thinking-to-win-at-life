# How to Use Systems Thinking to Win at Life

English and Russian LaTeX editions reconstructed from the eight-card public X post by [BookNote](https://x.com/BookNoteApp/status/2132106701067411949).

## Contents

- `output/pdf/en.pdf`, `output/pdf/ru.pdf` — finished eight-page editions.
- `en.tex`, `ru.tex` — selectable text and TikZ vector diagrams; the PDFs do not embed the source card images.
- `source/ocr.txt`, `source/ocr.swift` — OCR transcript with normalized text boxes and the macOS Vision OCR script.
- `source/images/` and `source/contact-sheet.jpg` — source cards used for transcription and visual reference.
- `source/post.json` — public post metadata.
- `QUALITY_CRITERIA.md` — acceptance criteria for content and visual fidelity to the source cards.

## Build

Compile from the repository root with XeLaTeX and Georgia installed:

```sh
xelatex -interaction=nonstopmode -halt-on-error -output-directory=output/pdf en.tex
xelatex -interaction=nonstopmode -halt-on-error -output-directory=output/pdf ru.tex
```

The source images and original post remain the property of their respective rights holders. They are included here as source references; this repository does not grant a license to those materials. The transcribed and translated text and vector redrawings are provided with attribution to the linked post.

---

# Как использовать системное мышление, чтобы побеждать в жизни

Английская и русская версии LaTeX, восстановленные по восьми карточкам публичной публикации [BookNote](https://x.com/BookNoteApp/status/2132106701067411949).

## Состав

- `output/pdf/en.pdf`, `output/pdf/ru.pdf` — готовые восьмистраничные версии.
- `en.tex`, `ru.tex` — текст набран в LaTeX, схемы нарисованы векторно с помощью TikZ; исходные карточки в PDF не встроены.
- `source/ocr.txt`, `source/ocr.swift` — распознанный текст с координатами блоков и скрипт OCR на базе macOS Vision.
- `source/images/` и `source/contact-sheet.jpg` — исходные карточки для сверки.
- `source/post.json` — метаданные публичной публикации.
- `QUALITY_CRITERIA.md` — критерии приёмки текстового и визуального сходства с исходными карточками.

Для сборки нужны XeLaTeX и шрифт Georgia; команды приведены выше. Права на исходные изображения и публикацию принадлежат соответствующим правообладателям. Их наличие в репозитории не передаёт лицензию на повторное использование.
