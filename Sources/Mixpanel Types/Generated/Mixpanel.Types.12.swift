public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var results: Mixpanel.DeleteSchemasResponse.Results?
        public var status: String?

        public init(results: Mixpanel.DeleteSchemasResponse.Results? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}

extension Mixpanel.DeleteSchemasResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var deleteCount: Int64?

        public init(deleteCount: Int64? = nil) {
            self.deleteCount = deleteCount
        }
    }
}
