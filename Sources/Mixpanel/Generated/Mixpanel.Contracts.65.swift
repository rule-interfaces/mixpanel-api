public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Workspace.Experiment {
    public struct Archive: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
        package let experimentId: String
    }
}

extension Mixpanel.Path.Workspace.Experiment {
    public var archive: Mixpanel.Path.Workspace.Experiment.Archive { .init(contract: contract, workspaceId: workspaceId, experimentId: experimentId) }
}

extension Mixpanel.Path.Workspace.Experiment.Archive {
    public func create(_ request: JSON) async throws(Mixpanel.Failure) -> Mixpanel.DeleteExperimentResponse {
        try await self.contract.workspaces.experiments.archive.create(workspaceId: self.workspaceId, experimentId: self.experimentId, request)
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.archive.delete(workspaceId: self.workspaceId, experimentId: self.experimentId)
    }
}
