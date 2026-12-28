public import Mixpanel_Types

extension Mixpanel.Path.Workspace.Experiment {
    public struct Decide: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
        package let experimentId: String
    }
}

extension Mixpanel.Path.Workspace.Experiment {
    public var decide: Mixpanel.Path.Workspace.Experiment.Decide { .init(contract: contract, workspaceId: workspaceId, experimentId: experimentId) }
}

extension Mixpanel.Path.Workspace.Experiment.Decide {
    public func update(success: Bool, variant: String? = nil, message: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.decide.update(
            workspaceId: self.workspaceId,
            experimentId: self.experimentId,
            MixpanelContracts.API.Workspaces.Experiments.Decide.Request.Update(success: success, variant: variant, message: message)
        )
    }
}
