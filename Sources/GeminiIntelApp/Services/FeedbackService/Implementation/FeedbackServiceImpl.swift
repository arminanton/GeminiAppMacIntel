
import Foundation

@MainActor
final class FeedbackServiceImpl {
    func submit(rating: Int, text: String) {
        VELogging.log("Feedback submitted: \(rating) stars, \(text)")
    }
}
