public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleTag: Hashable, Sendable, JSON.Coded {
        public var id: Double?
        public var name: String?

        public init(id: Double? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
