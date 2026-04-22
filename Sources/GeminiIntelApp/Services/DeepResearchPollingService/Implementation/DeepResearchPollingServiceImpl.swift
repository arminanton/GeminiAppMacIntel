import Combine
import Foundation

@MainActor
final class DeepResearchPollingServiceImpl: ObservableObject {
    @Published private(set) var jobs: [PollingJobState] = []

    func startJob(detail: String) -> String {
        let job = PollingJobState(kind: "deep_research", status: "queued", progress: 0, detail: detail)
        jobs.insert(job, at: 0)
        return job.id
    }

    func advance(jobID: String, progress: Double, detail: String) {
        guard let index = jobs.firstIndex(where: { $0.id == jobID }) else { return }
        jobs[index].status = progress >= 1 ? "completed" : "running"
        jobs[index].progress = max(0, min(1, progress))
        jobs[index].detail = detail
        jobs[index].updatedAt = Date()
    }
}
