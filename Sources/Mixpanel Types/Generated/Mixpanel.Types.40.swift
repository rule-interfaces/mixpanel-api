public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExperimentApiResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: [Mixpanel.ExperimentApiResponse]

        public init(status: String, results: [Mixpanel.ExperimentApiResponse]) {
            self.status = status
            self.results = results
        }
    }
}
