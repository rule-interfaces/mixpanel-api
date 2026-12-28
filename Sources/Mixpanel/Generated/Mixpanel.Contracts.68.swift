public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Workspace.Experiment {
    public struct Launch: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
        package let experimentId: String
    }
}

extension Mixpanel.Path.Workspace.Experiment {
    public var launch: Mixpanel.Path.Workspace.Experiment.Launch { .init(contract: contract, workspaceId: workspaceId, experimentId: experimentId) }
}

extension Mixpanel.Path.Workspace.Experiment.Launch {
    public func run(_ request: JSON) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.launch.run(workspaceId: self.workspaceId, experimentId: self.experimentId, request)
    }
}
