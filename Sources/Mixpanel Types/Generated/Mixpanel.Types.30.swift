public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFeatureFlagApiResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: [Mixpanel.FeatureFlagApiResponse]

        public init(status: String, results: [Mixpanel.FeatureFlagApiResponse]) {
            self.status = status
            self.results = results
        }
    }
}
