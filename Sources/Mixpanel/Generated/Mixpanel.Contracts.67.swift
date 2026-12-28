public import Mixpanel_Types

extension Mixpanel.Path.Workspace.Experiment {
    public struct ForceConclude: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
        package let experimentId: String
    }
}

extension Mixpanel.Path.Workspace.Experiment {
    public var forceConclude: Mixpanel.Path.Workspace.Experiment.ForceConclude { .init(contract: contract, workspaceId: workspaceId, experimentId: experimentId) }
}

extension Mixpanel.Path.Workspace.Experiment.ForceConclude {
    public func run(endDate: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.forceConclude.run(
            workspaceId: self.workspaceId,
            experimentId: self.experimentId,
            MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request.Run(endDate: endDate)
        )
    }
}
