
import Foundation

@MainActor
final class FileUploadServiceImpl {
    func acceptedFileTypes() -> [String] {
        ["public.image", "public.data", "com.adobe.pdf", "public.plain-text"]
    }
}
