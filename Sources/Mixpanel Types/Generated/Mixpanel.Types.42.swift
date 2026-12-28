public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInfo: Hashable, Sendable, JSON.Coded {
        public var id: Double?
        public var firstName: String?
        public var lastName: String?

        public init(id: Double? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
