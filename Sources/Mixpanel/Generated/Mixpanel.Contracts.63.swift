public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Workspace {
    public struct Experiments: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
    }
}

extension Mixpanel.Path.Workspace {
    public var experiments: Mixpanel.Path.Workspace.Experiments { .init(contract: contract, workspaceId: workspaceId) }
}

extension Mixpanel.Path.Workspace.Experiments {
    public func list() async throws(Mixpanel.Failure) -> Mixpanel.ListExperimentResponse { try await self.contract.workspaces.experiments.list(workspaceId: self.workspaceId) }

    public func create(
        name: String,
        description: String? = nil,
        hypothesis: String? = nil,
        settings: JSON? = nil,
        variants: [JSON]? = nil,
        metrics: [JSON]? = nil,
        globalAccessType: String? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.create(
            workspaceId: self.workspaceId,
            MixpanelContracts.API.Workspaces.Experiments.Request.Create(
                name: name,
                description: description,
                hypothesis: hypothesis,
                settings: settings,
                variants: variants,
                metrics: metrics,
                globalAccessType: globalAccessType
            )
        )
    }
}
