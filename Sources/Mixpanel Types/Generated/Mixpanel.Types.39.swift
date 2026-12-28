public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleExperimentApiResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.SingleExperimentApiResponse.Status
        public var results: Mixpanel.ExperimentApiResponse

        public init(results: Mixpanel.ExperimentApiResponse) {
            self.results = results
            self.status = .ok
        }

        private init(status: Mixpanel.SingleExperimentApiResponse.Status, results: Mixpanel.ExperimentApiResponse) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.SingleExperimentApiResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.SingleExperimentApiResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}
