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

extension MixpanelContracts.API.Projects.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: Int64,
                workspaceId: Int64,
                _ query: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery
            ) async throws(Mixpanel.Failure) -> Mixpanel.ListFeatureFlagResponse
            func create(
                projectId: Int64,
                workspaceId: Int64,
                _ request: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create
            ) async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse
            func get(projectId: Int64, workspaceId: Int64, flagId: String) async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse
            func replace(
                projectId: Int64,
                workspaceId: Int64,
                flagId: String,
                _ request: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace
            ) async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse
            func delete(projectId: Int64, workspaceId: Int64, flagId: String) async throws(Mixpanel.Failure) -> Mixpanel.DeleteFeatureFlagResponse
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags: HTTP.Interface {}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "workspaces"
        \.workspaceId
        "feature-flags"
        HTTP.Query.form(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.self)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "workspaces"
        \.workspaceId
        "feature-flags"
        HTTP.Body.json(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "workspaces"
        \.workspaceId
        "feature-flags"
        \.flagId
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/app/projects"
        \.projectId
        "workspaces"
        \.workspaceId
        "feature-flags"
        \.flagId
        HTTP.Body.json(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.self)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "workspaces"
        \.workspaceId
        "feature-flags"
        \.flagId
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeArchived: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.IncludeArchived?

        public init(includeArchived: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.IncludeArchived? = nil) {
            self.includeArchived = includeArchived
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var tags: [String]
        public var context: String
        public var servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.ServingMethod
        public var ruleset: Mixpanel.ManagementRuleSet
        public var description: String?
        public var experimentId: String?
        public var status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.Status?
        public var dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.DataGroupId?
        public var workspaceId: Int64?
        public var isExperimentActive: Bool?
        public var hashSalt: String?
        public var resetHashSalt: Bool?

        public init(
            name: String,
            key: String,
            tags: [String],
            context: String,
            servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.ServingMethod,
            ruleset: Mixpanel.ManagementRuleSet,
            description: String? = nil,
            experimentId: String? = nil,
            status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.Status? = nil,
            dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.DataGroupId? = nil,
            workspaceId: Int64? = nil,
            isExperimentActive: Bool? = nil,
            hashSalt: String? = nil,
            resetHashSalt: Bool? = nil
        ) {
            self.name = name
            self.key = key
            self.tags = tags
            self.context = context
            self.servingMethod = servingMethod
            self.ruleset = ruleset
            self.description = description
            self.experimentId = experimentId
            self.status = status
            self.dataGroupId = dataGroupId
            self.workspaceId = workspaceId
            self.isExperimentActive = isExperimentActive
            self.hashSalt = hashSalt
            self.resetHashSalt = resetHashSalt
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var tags: [String]
        public var context: String
        public var servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.ServingMethod
        public var ruleset: Mixpanel.ManagementRuleSet
        public var description: String?
        public var experimentId: String?
        public var status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.Status?
        public var dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.DataGroupId?
        public var workspaceId: Int64?
        public var isExperimentActive: Bool?
        public var hashSalt: String?
        public var resetHashSalt: Bool?

        public init(
            name: String,
            key: String,
            tags: [String],
            context: String,
            servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.ServingMethod,
            ruleset: Mixpanel.ManagementRuleSet,
            description: String? = nil,
            experimentId: String? = nil,
            status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.Status? = nil,
            dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.DataGroupId? = nil,
            workspaceId: Int64? = nil,
            isExperimentActive: Bool? = nil,
            hashSalt: String? = nil,
            resetHashSalt: Bool? = nil
        ) {
            self.name = name
            self.key = key
            self.tags = tags
            self.context = context
            self.servingMethod = servingMethod
            self.ruleset = ruleset
            self.description = description
            self.experimentId = experimentId
            self.status = status
            self.dataGroupId = dataGroupId
            self.workspaceId = workspaceId
            self.isExperimentActive = isExperimentActive
            self.hashSalt = hashSalt
            self.resetHashSalt = resetHashSalt
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.IncludeArchived {
    public var description: String { rawValue }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery {
    public enum IncludeArchived: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.DataGroupId {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.ServingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            case "remote_or_local": .remoteOrLocal
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .remoteOrLocal: "remote_or_local"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case archived
        case other(String)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create {
    public enum DataGroupId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create {
    public enum ServingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case remoteOrLocal
        case remoteOnly
        case other(String)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.DataGroupId {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.ServingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            case "remote_or_local": .remoteOrLocal
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .remoteOrLocal: "remote_or_local"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case archived
        case other(String)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace {
    public enum DataGroupId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace {
    public enum ServingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case remoteOrLocal
        case remoteOnly
        case other(String)
    }
}
