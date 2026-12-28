public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: Mixpanel.DeleteAnnotationsResponse.Results

        public init(status: String, results: Mixpanel.DeleteAnnotationsResponse.Results) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.DeleteAnnotationsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Double?

        public init(id: Double? = nil) {
            self.id = id
        }
    }
}
