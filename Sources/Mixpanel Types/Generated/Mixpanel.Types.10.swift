import Coder_Macros
public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaEntry: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: Mixpanel.SchemaEntry.EntityType
        public var name: String
        @Named("schemaJson")
        public var schemaJson: Mixpanel.Schema

        public init(entityType: Mixpanel.SchemaEntry.EntityType, name: String, schemaJson: Mixpanel.Schema) {
            self.entityType = entityType
            self.name = name
            self.schemaJson = schemaJson
        }
    }
}

extension Mixpanel.SchemaEntry.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "profile": .profile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .profile: "profile"
        case .other(let value): value
        }
    }
}

extension Mixpanel.SchemaEntry {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case profile
        case other(String)
    }
}
