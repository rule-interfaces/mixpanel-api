public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUploadSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var results: Mixpanel.BatchUploadSchemasResponse.Results?
        public var status: String?

        public init(results: Mixpanel.BatchUploadSchemasResponse.Results? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}

extension Mixpanel.BatchUploadSchemasResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var added: Int64?
        public var deleted: Int64?

        public init(added: Int64? = nil, deleted: Int64? = nil) {
            self.added = added
            self.deleted = deleted
        }
    }
}
