import Combine
import Foundation

@MainActor
final class VideoGenerationPollingServiceImpl: ObservableObject {
    @Published private(set) var jobs: [PollingJobState] = []

    func queue(prompt: String) -> String {
        let job = PollingJobState(kind: "video_generation", status: "queued", progress: 0, detail: prompt)
        jobs.insert(job, at: 0)
        return job.id
    }

    func update(jobID: String, progress: Double, detail: String) {
        guard let index = jobs.firstIndex(where: { $0.id == jobID }) else { return }
        jobs[index].status = progress >= 1 ? "completed" : "rendering"
        jobs[index].progress = max(0, min(1, progress))
        jobs[index].detail = detail
        jobs[index].updatedAt = Date()
    }
}
