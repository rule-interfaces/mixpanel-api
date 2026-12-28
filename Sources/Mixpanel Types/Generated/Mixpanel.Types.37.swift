public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteExperimentApiResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.DeleteExperimentApiResponse.Status
        public var results: JSON

        public init(results: JSON) {
            self.results = results
            self.status = .ok
        }

        private init(status: Mixpanel.DeleteExperimentApiResponse.Status, results: JSON) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.DeleteExperimentApiResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.DeleteExperimentApiResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}
