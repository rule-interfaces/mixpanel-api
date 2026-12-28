public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Workspaces.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForceConclude: ForceConclude.Interface, Sendable {
        public protocol Interface {
            func run(
                workspaceId: Int64,
                experimentId: String,
                _ request: MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request.Run
            ) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.ForceConclude: HTTP.Interface {}

extension MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        "force_conclude"
        HTTP.Body.json(MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request.Run.self)
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.ForceConclude {
    public enum Request {}
}

extension MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var endDate: String?

        public init(endDate: String? = nil) {
            self.endDate = endDate
        }
    }
}
