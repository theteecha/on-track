import Foundation

public struct LiveHRPipelineSnapshot: Equatable {
    public let samples: [HRSample]
    public let latestSample: HRSample?
    public let qualityMetrics: HRDataQualityMetrics

    public init(samples: [HRSample], latestSample: HRSample?, qualityMetrics: HRDataQualityMetrics) {
        self.samples = samples
        self.latestSample = latestSample
        self.qualityMetrics = qualityMetrics
    }
}
