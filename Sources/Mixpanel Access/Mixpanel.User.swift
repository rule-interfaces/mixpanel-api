extension Mixpanel {
    @frozen public struct User: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mixpanel.User: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mixpanel.User: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}
