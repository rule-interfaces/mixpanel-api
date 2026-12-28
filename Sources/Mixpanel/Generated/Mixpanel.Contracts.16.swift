public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mixpanel_Types

extension MixpanelContracts.API.Workspaces.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(workspaceId: Int64, experimentId: String, _ request: JSON) async throws(Mixpanel.Failure) -> Mixpanel.DeleteExperimentResponse
            func delete(workspaceId: Int64, experimentId: String) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Archive: HTTP.Interface {}

extension MixpanelContracts.API.Workspaces.Experiments.Archive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        "archive"
        HTTP.Body.json(JSON.self)
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Archive.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        "archive"
    }
}
