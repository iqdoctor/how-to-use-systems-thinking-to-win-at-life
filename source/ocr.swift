import Foundation
import Vision
import ImageIO

let files = (1...8).map { String(format: "source/images/%02d.jpg", $0) }
for file in files {
    let url = URL(fileURLWithPath: file)
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        fputs("Could not load \(file)\n", stderr); continue
    }
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    request.recognitionLanguages = ["en-US"]
    request.usesLanguageCorrection = true
    let handler = VNImageRequestHandler(cgImage: image)
    do {
        try handler.perform([request])
        print("\n### \(file) ###")
        for item in request.results ?? [] {
            guard let text = item.topCandidates(1).first?.string else { continue }
            let b = item.boundingBox
            print(String(format: "[%0.3f,%0.3f,%0.3f,%0.3f] %@", b.origin.x, b.origin.y, b.size.width, b.size.height, text))
        }
    } catch { fputs("OCR error \(file): \(error)\n", stderr) }
}
