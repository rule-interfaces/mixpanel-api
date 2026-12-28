public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleFeatureFlagApiResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.SingleFeatureFlagApiResponse.Status
        public var results: Mixpanel.FeatureFlagApiResponse

        public init(results: Mixpanel.FeatureFlagApiResponse) {
            self.results = results
            self.status = .ok
        }

        private init(status: Mixpanel.SingleFeatureFlagApiResponse.Status, results: Mixpanel.FeatureFlagApiResponse) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.SingleFeatureFlagApiResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.SingleFeatureFlagApiResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}
