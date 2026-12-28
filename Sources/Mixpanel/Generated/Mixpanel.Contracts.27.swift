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
    public struct RemoveFromProject: RemoveFromProject.Interface, Sendable {
        public protocol Interface {
            func create(
                organizationId: Int64,
                _ request: MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject: HTTP.Interface {}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/organizations"
        \.organizationId
        "service-accounts/remove-from-project"
        HTTP.Body.json(MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create.self)
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject {
    public enum Request {}
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projects: [MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create.Projects]

        public init(projects: [MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create.Projects]) {
            self.projects = projects
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject {
    public enum Reply {}
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var serviceAccountIds: [Int64]

        public init(id: Int64, serviceAccountIds: [Int64]) {
            self.id = id
            self.serviceAccountIds = serviceAccountIds
        }
    }
}
