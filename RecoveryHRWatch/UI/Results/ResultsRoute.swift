import Foundation

public struct ResultsRoute {
    private let mapper: SessionResultMapper

    public init(mapper: SessionResultMapper = SessionResultMapper()) {
        self.mapper = mapper
    }

    public func start(
        output: SessionMetricOutput,
        completedAt: Date,
        coordinator: AppCoordinator
    ) -> ResultsViewModel {
        let payload = mapper.map(output: output, timestamp: completedAt)
        coordinator.showResults(payload)
        return render(payload: payload)
    }

    public func render(payload: SessionResultPayload) -> ResultsViewModel {
        ResultsView(payload: payload).render()
    }
}
