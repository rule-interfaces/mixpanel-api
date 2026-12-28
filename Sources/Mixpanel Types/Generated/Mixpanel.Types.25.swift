public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckDeletionResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: Mixpanel.DeletionJobResult

        public init(status: String, results: Mixpanel.DeletionJobResult) {
            self.status = status
            self.results = results
        }
    }
}
