public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mixpanel_Types

extension MixpanelContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.ListServiceAccountsForProjectResponse
        }
    }
}

extension MixpanelContracts.API.Projects.ServiceAccounts: HTTP.Interface {}

extension MixpanelContracts.API.Projects.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "service-accounts"
    }
}
