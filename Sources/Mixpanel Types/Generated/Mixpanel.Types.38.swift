public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentApiErrorResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.ExperimentApiErrorResponse.Status
        public var type: String
        public var error: Mixpanel.ExperimentApiErrorResponse.Error

        public init(type: String, error: Mixpanel.ExperimentApiErrorResponse.Error) {
            self.type = type
            self.error = error
            self.status = .error
        }

        private init(status: Mixpanel.ExperimentApiErrorResponse.Status, type: String, error: Mixpanel.ExperimentApiErrorResponse.Error) {
            self.status = status
            self.type = type
            self.error = error
        }
    }
}

extension Mixpanel.ExperimentApiErrorResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.ExperimentApiErrorResponse.Error {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mixpanel.ExperimentApiErrorResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}

extension Mixpanel.ExperimentApiErrorResponse {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}
