public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFeatureFlagApiResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.DeleteFeatureFlagApiResponse.Status
        public var results: JSON

        public init(results: JSON) {
            self.results = results
            self.status = .ok
        }

        private init(status: Mixpanel.DeleteFeatureFlagApiResponse.Status, results: JSON) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.DeleteFeatureFlagApiResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.DeleteFeatureFlagApiResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}
