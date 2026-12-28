public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Organizations.ServiceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddToProject: AddToProject.Interface, Sendable {
        public protocol Interface {
            func create(
                organizationId: Int64,
                _ request: MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject: HTTP.Interface {}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/organizations"
        \.organizationId
        "service-accounts/add-to-project"
        HTTP.Body.json(MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.self)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject {
    public enum Request {}
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projects: [MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects]
        public var serviceAccountIds: [Int64]

        public init(projects: [MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects], serviceAccountIds: [Int64]) {
            self.projects = projects
            self.serviceAccountIds = serviceAccountIds
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject {
    public enum Reply {}
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects.Role {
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

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case analyst
        case consumer
        case other(String)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var role: MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects.Role

        public init(id: Int64, role: MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects.Role) {
            self.id = id
            self.role = role
        }
    }
}
