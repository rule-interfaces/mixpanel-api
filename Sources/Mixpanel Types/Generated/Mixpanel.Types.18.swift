public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportJobHistory: Hashable, Sendable, JSON.Coded {
        public var runs: [Mixpanel.ImportJobHistory.Runs]?

        public init(runs: [Mixpanel.ImportJobHistory.Runs]? = nil) {
            self.runs = runs
        }
    }
}

extension Mixpanel.ImportJobHistory.Runs.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Mixpanel.ImportJobHistory.Runs {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case cancelled
        case other(String)
    }
}

extension Mixpanel.ImportJobHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runs: Hashable, Sendable, JSON.Coded {
        public var status: Mixpanel.ImportJobHistory.Runs.Status?
        public var startTime: Int64?
        public var endTime: Int64?
        public var numEventsImported: Int64?

        public init(status: Mixpanel.ImportJobHistory.Runs.Status? = nil, startTime: Int64? = nil, endTime: Int64? = nil, numEventsImported: Int64? = nil) {
            self.status = status
            self.startTime = startTime
            self.endTime = endTime
            self.numEventsImported = numEventsImported
        }
    }
}
