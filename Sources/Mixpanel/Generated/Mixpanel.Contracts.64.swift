public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Workspace {
    public struct Experiment: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
        package let experimentId: String
    }
}

extension Mixpanel.Path.Workspace {
    public func experiment(_ experimentId: String) -> Mixpanel.Path.Workspace.Experiment { .init(contract: contract, workspaceId: workspaceId, experimentId: experimentId) }
}

extension Mixpanel.Path.Workspace.Experiment {
    public func get() async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.get(workspaceId: self.workspaceId, experimentId: self.experimentId)
    }

    public func update(
        name: String? = nil,
        description: String? = nil,
        hypothesis: String? = nil,
        status: String? = nil,
        settings: JSON? = nil,
        variants: [JSON]? = nil,
        metrics: [JSON]? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        exposuresCache: JSON? = nil,
        resultsCache: JSON? = nil,
        tags: [String]? = nil,
        globalAccessType: String? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse {
        try await self.contract.workspaces.experiments.update(
            workspaceId: self.workspaceId,
            experimentId: self.experimentId,
            MixpanelContracts.API.Workspaces.Experiments.Request.Update(
                name: name,
                description: description,
                hypothesis: hypothesis,
                status: status,
                settings: settings,
                variants: variants,
                metrics: metrics,
                startDate: startDate,
                endDate: endDate,
                exposuresCache: exposuresCache,
                resultsCache: resultsCache,
                tags: tags,
                globalAccessType: globalAccessType
            )
        )
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.DeleteExperimentResponse {
        try await self.contract.workspaces.experiments.delete(workspaceId: self.workspaceId, experimentId: self.experimentId)
    }
}
