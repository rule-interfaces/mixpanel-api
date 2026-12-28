import Coder_Macros
public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var properties: [String: Mixpanel.Schema.Properties]?
        public var metadata: Mixpanel.Schema.Metadata?

        public init(description: String? = nil, properties: [String: Mixpanel.Schema.Properties]? = nil, metadata: Mixpanel.Schema.Metadata? = nil) {
            self.description = description
            self.properties = properties
            self.metadata = metadata
        }
    }
}

extension Mixpanel.Schema.Properties.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "array": .array
            case "boolean": .boolean
            case "integer": .integer
            case "null": .null
            case "number": .number
            case "object": .object
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .array: "array"
        case .boolean: "boolean"
        case .integer: "integer"
        case .null: "null"
        case .number: "number"
        case .object: "object"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Mixpanel.Schema.Properties.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComMixpanel: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var hidden: Bool?
        public var dropped: Bool?

        public init(displayName: String? = nil, hidden: Bool? = nil, dropped: Bool? = nil) {
            self.displayName = displayName
            self.hidden = hidden
            self.dropped = dropped
        }
    }
}

extension Mixpanel.Schema.Properties {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case boolean
        case integer
        case null
        case number
        case object
        case string
        case other(String)
    }
}

extension Mixpanel.Schema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("com.mixpanel")
        public var comMixpanel: Mixpanel.Schema.Properties.Metadata.ComMixpanel?

        public init(comMixpanel: Mixpanel.Schema.Properties.Metadata.ComMixpanel? = nil) {
            self.comMixpanel = comMixpanel
        }
    }
}

extension Mixpanel.Schema.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComMixpanel: Hashable, Sendable, JSON.Coded {
        @Named("$source")
        public var source: String?
        @Named("displayName")
        public var displayName: String?
        public var tags: [String]?
        public var hidden: Bool?
        public var dropped: Bool?
        public var contacts: [String]?
        @Named("teamContacts")
        public var teamContacts: [String]?

        public init(source: String? = nil, displayName: String? = nil, tags: [String]? = nil, hidden: Bool? = nil, dropped: Bool? = nil, contacts: [String]? = nil, teamContacts: [String]? = nil) {
            self.source = source
            self.displayName = displayName
            self.tags = tags
            self.hidden = hidden
            self.dropped = dropped
            self.contacts = contacts
            self.teamContacts = teamContacts
        }
    }
}

extension Mixpanel.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var type: Mixpanel.Schema.Properties.TypeValue
        public var description: String?
        public var metadata: Mixpanel.Schema.Properties.Metadata?

        public init(type: Mixpanel.Schema.Properties.TypeValue, description: String? = nil, metadata: Mixpanel.Schema.Properties.Metadata? = nil) {
            self.type = type
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Mixpanel.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("com.mixpanel")
        public var comMixpanel: Mixpanel.Schema.Metadata.ComMixpanel?

        public init(comMixpanel: Mixpanel.Schema.Metadata.ComMixpanel? = nil) {
            self.comMixpanel = comMixpanel
        }
    }
}
