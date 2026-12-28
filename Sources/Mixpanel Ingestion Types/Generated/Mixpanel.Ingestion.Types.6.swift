public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Mixpanel.Ingestion.Variant.Value
        public var isControl: Bool
        public var split: Double
        public var isSticky: Bool?

        public init(key: String, value: Mixpanel.Ingestion.Variant.Value, isControl: Bool, split: Double, isSticky: Bool? = nil) {
            self.key = key
            self.value = value
            self.isControl = isControl
            self.split = split
            self.isSticky = isSticky
        }
    }
}

extension Mixpanel.Ingestion.Variant.Value {
    public static var coder: Mixpanel.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mixpanel.Ingestion.Variant {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
