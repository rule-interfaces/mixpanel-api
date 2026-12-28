public import Mixpanel_Types

extension Mixpanel.Path.Project.Workspace {
    public struct Flag: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let workspaceId: Int64
        package let flagId: String
    }
}

extension Mixpanel.Path.Project.Workspace {
    public func flag(_ flagId: String) -> Mixpanel.Path.Project.Workspace.Flag { .init(contract: contract, projectId: projectId, workspaceId: workspaceId, flagId: flagId) }
}

extension Mixpanel.Path.Project.Workspace.Flag {
    public func get() async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse {
        try await self.contract.projects.workspaces.featureFlags.get(projectId: self.projectId, workspaceId: self.workspaceId, flagId: self.flagId)
    }

    public func replace(
        name: String,
        key: String,
        tags: [String],
        context: String,
        servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.ServingMethod,
        ruleset: Mixpanel.ManagementRuleSet,
        description: String? = nil,
        experimentId: String? = nil,
        status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.Status? = nil,
        dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.DataGroupId? = nil,
        workspaceId: Int64? = nil,
        isExperimentActive: Bool? = nil,
        hashSalt: String? = nil,
        resetHashSalt: Bool? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse {
        try await self.contract.projects.workspaces.featureFlags.replace(
            projectId: self.projectId,
            workspaceId: self.workspaceId,
            flagId: self.flagId,
            MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace(
                name: name,
                key: key,
                tags: tags,
                context: context,
                servingMethod: servingMethod,
                ruleset: ruleset,
                description: description,
                experimentId: experimentId,
                status: status,
                dataGroupId: dataGroupId,
                workspaceId: workspaceId,
                isExperimentActive: isExperimentActive,
                hashSalt: hashSalt,
                resetHashSalt: resetHashSalt
            )
        )
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.DeleteFeatureFlagResponse {
        try await self.contract.projects.workspaces.featureFlags.delete(projectId: self.projectId, workspaceId: self.workspaceId, flagId: self.flagId)
    }
}
