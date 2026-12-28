public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectedVariant: Hashable, Sendable, JSON.Coded {
        public var variantKey: String
        public var variantValue: Mixpanel.Ingestion.SelectedVariant.VariantValue
        public var experimentId: String?
        public var isExperimentActive: Bool?
        public var isQaTester: Bool?

        public init(variantKey: String, variantValue: Mixpanel.Ingestion.SelectedVariant.VariantValue, experimentId: String? = nil, isExperimentActive: Bool? = nil, isQaTester: Bool? = nil) {
            self.variantKey = variantKey
            self.variantValue = variantValue
            self.experimentId = experimentId
            self.isExperimentActive = isExperimentActive
            self.isQaTester = isQaTester
        }
    }
}

extension Mixpanel.Ingestion.SelectedVariant.VariantValue {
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

extension Mixpanel.Ingestion.SelectedVariant {
    public enum VariantValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
