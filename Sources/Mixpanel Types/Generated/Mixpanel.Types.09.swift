public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Mixpanel.SchemaEntry]?
        public var status: String?

        public init(results: [Mixpanel.SchemaEntry]? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}
