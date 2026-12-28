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
    public struct Decide: Decide.Interface, Sendable {
        public protocol Interface {
            func update(
                workspaceId: Int64,
                experimentId: String,
                _ request: MixpanelContracts.API.Workspaces.Experiments.Decide.Request.Update
            ) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Decide: HTTP.Interface {}

extension MixpanelContracts.API.Workspaces.Experiments.Decide.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        "decide"
        HTTP.Body.json(MixpanelContracts.API.Workspaces.Experiments.Decide.Request.Update.self)
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Decide {
    public enum Request {}
}

extension MixpanelContracts.API.Workspaces.Experiments.Decide.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var variant: String?
        public var message: String?

        public init(success: Bool, variant: String? = nil, message: String? = nil) {
            self.success = success
            self.variant = variant
            self.message = message
        }
    }
}
