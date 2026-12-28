public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementVariant: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Mixpanel.ManagementVariant.Value
        public var isControl: Bool
        public var split: Double
        public var description: String?
        public var isSticky: Bool?

        public init(key: String, value: Mixpanel.ManagementVariant.Value, isControl: Bool, split: Double, description: String? = nil, isSticky: Bool? = nil) {
            self.key = key
            self.value = value
            self.isControl = isControl
            self.split = split
            self.description = description
            self.isSticky = isSticky
        }
    }
}

extension Mixpanel.ManagementVariant.Value {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mixpanel.ManagementVariant {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
