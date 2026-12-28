public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestUsers: Hashable, Sendable, JSON.Coded {
        public var users: [String: String]?

        public init(users: [String: String]? = nil) {
            self.users = users
        }
    }
}
