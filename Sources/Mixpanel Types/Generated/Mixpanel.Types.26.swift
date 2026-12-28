public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServiceAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Mixpanel.ServiceAccountRead]?
        public var status: String?

        public init(results: [Mixpanel.ServiceAccountRead]? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}
