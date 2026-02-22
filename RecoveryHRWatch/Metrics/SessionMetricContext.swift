import Foundation

public struct SessionMetricContext {
    public let windows: [MetricWindowType: MetricWindow]

    public init(windows: [MetricWindowType: MetricWindow]) {
        self.windows = windows
    }

    public func window(for type: MetricWindowType) -> MetricWindow? {
        windows[type]
    }

    public static func from(
        hr1Start: Date,
        hr1End: Date,
        hr2Start: Date,
        hr2End: Date,
        hr3Start: Date,
        hr3End: Date,
        hr4Start: Date,
        hr4End: Date
    ) -> SessionMetricContext {
        let map: [MetricWindowType: MetricWindow] = [
            .hr1Average: MetricWindow(type: .hr1Average, start: hr1Start, end: hr1End),
            .hr2Rise: MetricWindow(type: .hr2Rise, start: hr2Start, end: hr2End),
            .hr3Recovery: MetricWindow(type: .hr3Recovery, start: hr3Start, end: hr3End),
            .hr4Average: MetricWindow(type: .hr4Average, start: hr4Start, end: hr4End)
        ]
        return SessionMetricContext(windows: map)
    }
}
