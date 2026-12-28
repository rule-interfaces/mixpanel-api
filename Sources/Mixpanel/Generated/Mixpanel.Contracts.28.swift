public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            var addToProject: MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject { get }
            var removeFromProject: MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject { get }
            func list(organizationId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.ListServiceAccountsResponse
            func create(organizationId: Int64, _ request: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create) async throws(Mixpanel.Failure) -> Mixpanel.CreateServiceAccountResponse
            func get(organizationId: Int64, serviceAccountId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.ServiceAccountRead
            func delete(organizationId: Int64, serviceAccountId: Int64) async throws(Mixpanel.Failure) -> JSON
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts: HTTP.Interface {}

extension MixpanelContracts.API.Organizations.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/organizations"
        \.organizationId
        "service-accounts"
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/organizations"
        \.organizationId
        "service-accounts"
        HTTP.Body.json(MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.self)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/organizations"
        \.organizationId
        "service-accounts"
        \.serviceAccountId
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/organizations"
        \.organizationId
        "service-accounts"
        \.serviceAccountId
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts {
    public enum Request {}
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var role: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Role?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var projects: [MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects]?

        public init(
            username: String,
            role: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Role? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            projects: [MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects]? = nil
        ) {
            self.username = username
            self.role = role
            self.expires = expires
            self.projects = projects
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "admin": .admin
            case "analyst": .analyst
            case "consumer": .consumer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .admin: "admin"
        case .analyst: "analyst"
        case .consumer: "consumer"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "admin": .admin
            case "analyst": .analyst
            case "consumer": .consumer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .admin: "admin"
        case .analyst: "analyst"
        case .consumer: "consumer"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case analyst
        case consumer
        case other(String)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case analyst
        case consumer
        case other(String)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var role: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects.Role?

        public init(id: Int64? = nil, role: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects.Role? = nil) {
            self.id = id
            self.role = role
        }
    }
}
