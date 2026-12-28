import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.ListSchemasResponse
            func create(projectId: Int64, _ request: MixpanelContracts.API.Projects.Schemas.Request.Create) async throws(Mixpanel.Failure) -> Mixpanel.BatchUploadSchemasResponse
            func delete(projectId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse
            func list(
                projectId: Int64,
                entityType: String,
                _ query: MixpanelContracts.API.Projects.Schemas.Request.ListProjectIdEntityTypeQuery
            ) async throws(Mixpanel.Failure) -> Mixpanel.ListSchemasResponse
            func delete(
                projectId: Int64,
                entityType: String,
                _ query: MixpanelContracts.API.Projects.Schemas.Request.DeleteProjectIdEntityTypeQuery
            ) async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse
            func get(projectId: Int64, entityType: String, name: String) async throws(Mixpanel.Failure) -> Mixpanel.Schema
            func update(
                projectId: Int64,
                entityType: String,
                name: String,
                _ request: MixpanelContracts.API.Projects.Schemas.Request.Update
            ) async throws(Mixpanel.Failure) -> Mixpanel.UploadSchemasResponse
            func delete(projectId: Int64, entityType: String, name: String) async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas: HTTP.Interface {}

extension MixpanelContracts.API.Projects.Schemas.ListProjectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "schemas"
    }
}

extension MixpanelContracts.API.Projects.Schemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "schemas"
        HTTP.Body.json(MixpanelContracts.API.Projects.Schemas.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.Schemas.DeleteProjectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "schemas"
    }
}

extension MixpanelContracts.API.Projects.Schemas.ListProjectIdEntityType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "schemas"
        \.entityType
        HTTP.Query.form(MixpanelContracts.API.Projects.Schemas.Request.ListProjectIdEntityTypeQuery.self)
    }
}

extension MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "schemas"
        \.entityType
        HTTP.Query.form(MixpanelContracts.API.Projects.Schemas.Request.DeleteProjectIdEntityTypeQuery.self)
    }
}

extension MixpanelContracts.API.Projects.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "schemas"
        \.entityType
        \.name
    }
}

extension MixpanelContracts.API.Projects.Schemas.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "schemas"
        \.entityType
        \.name
        HTTP.Body.json(MixpanelContracts.API.Projects.Schemas.Request.Update.self)
    }
}

extension MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "schemas"
        \.entityType
        \.name
    }
}

extension MixpanelContracts.API.Projects.Schemas {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entries: [Mixpanel.SchemaEntry]
        public var truncate: Bool?

        public init(entries: [Mixpanel.SchemaEntry], truncate: Bool? = nil) {
            self.entries = entries
            self.truncate = truncate
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProjectIdEntityTypeQuery: Hashable, Sendable, Form.Coded {
        public var entityName: String?

        public init(entityName: String? = nil) {
            self.entityName = entityName
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteProjectIdEntityTypeQuery: Hashable, Sendable, Form.Coded {
        public var entityName: String?

        public init(entityName: String? = nil) {
            self.entityName = entityName
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var properties: [String: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties]?
        public var metadata: MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata?

        public init(
            description: String? = nil,
            properties: [String: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties]? = nil,
            metadata: MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata? = nil
        ) {
            self.description = description
            self.properties = properties
            self.metadata = metadata
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.TypeValue {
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

extension MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata {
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

extension MixpanelContracts.API.Projects.Schemas.Request.Update.Properties {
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

extension MixpanelContracts.API.Projects.Schemas.Request.Update.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("com.mixpanel")
        public var comMixpanel: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata.ComMixpanel?

        public init(comMixpanel: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata.ComMixpanel? = nil) {
            self.comMixpanel = comMixpanel
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata {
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

extension MixpanelContracts.API.Projects.Schemas.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var type: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.TypeValue
        public var description: String?
        public var metadata: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata?

        public init(
            type: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.TypeValue,
            description: String? = nil,
            metadata: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata? = nil
        ) {
            self.type = type
            self.description = description
            self.metadata = metadata
        }
    }
}

extension MixpanelContracts.API.Projects.Schemas.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("com.mixpanel")
        public var comMixpanel: MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata.ComMixpanel?

        public init(comMixpanel: MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata.ComMixpanel? = nil) {
            self.comMixpanel = comMixpanel
        }
    }
}
