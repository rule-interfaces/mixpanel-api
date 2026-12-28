public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationsEntry: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var description: String?
        public var id: Double?
        public var user: Mixpanel.UserInfo?
        public var tags: [Mixpanel.SimpleTag]?

        public init(date: String? = nil, description: String? = nil, id: Double? = nil, user: Mixpanel.UserInfo? = nil, tags: [Mixpanel.SimpleTag]? = nil) {
            self.date = date
            self.description = description
            self.id = id
            self.user = user
            self.tags = tags
        }
    }
}
