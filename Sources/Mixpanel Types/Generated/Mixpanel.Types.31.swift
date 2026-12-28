public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementApiErrorResponse: Hashable, Sendable, JSON.Coded {
        public let status: Mixpanel.ManagementApiErrorResponse.Status
        public var type: String
        public var error: Mixpanel.ManagementApiErrorResponse.Error

        public init(type: String, error: Mixpanel.ManagementApiErrorResponse.Error) {
            self.type = type
            self.error = error
            self.status = .error
        }

        private init(status: Mixpanel.ManagementApiErrorResponse.Status, type: String, error: Mixpanel.ManagementApiErrorResponse.Error) {
            self.status = status
            self.type = type
            self.error = error
        }
    }
}

extension Mixpanel.ManagementApiErrorResponse.Status {
    public var description: String { rawValue }
}

extension Mixpanel.ManagementApiErrorResponse.Error {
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

extension Mixpanel.ManagementApiErrorResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}

extension Mixpanel.ManagementApiErrorResponse {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}
