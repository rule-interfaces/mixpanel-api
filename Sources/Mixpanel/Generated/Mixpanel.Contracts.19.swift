public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mixpanel_Types

extension MixpanelContracts.API.Workspaces.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Launch: Launch.Interface, Sendable {
        public protocol Interface {
            func run(workspaceId: Int64, experimentId: String, _ request: JSON) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Launch: HTTP.Interface {}

extension MixpanelContracts.API.Workspaces.Experiments.Launch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        "launch"
        HTTP.Body.json(JSON.self)
    }
}
