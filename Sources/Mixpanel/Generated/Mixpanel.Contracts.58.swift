public import Mixpanel_Types

extension Mixpanel.Path.Project.Workspace {
    public struct FeatureFlags: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let workspaceId: Int64
    }
}

extension Mixpanel.Path.Project.Workspace {
    public var featureFlags: Mixpanel.Path.Project.Workspace.FeatureFlags { .init(contract: contract, projectId: projectId, workspaceId: workspaceId) }
}

extension Mixpanel.Path.Project.Workspace.FeatureFlags {
    public func list(
        includeArchived: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.IncludeArchived? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.ListFeatureFlagResponse {
        try await self.contract.projects.workspaces.featureFlags.list(
            projectId: self.projectId,
            workspaceId: self.workspaceId,
            MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery(includeArchived: includeArchived)
        )
    }

    public func create(
        name: String,
        key: String,
        tags: [String],
        context: String,
        servingMethod: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.ServingMethod,
        ruleset: Mixpanel.ManagementRuleSet,
        description: String? = nil,
        experimentId: String? = nil,
        status: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.Status? = nil,
        dataGroupId: MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.DataGroupId? = nil,
        workspaceId: Int64? = nil,
        isExperimentActive: Bool? = nil,
        hashSalt: String? = nil,
        resetHashSalt: Bool? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.SingleFeatureFlagResponse {
        try await self.contract.projects.workspaces.featureFlags.create(
            projectId: self.projectId,
            workspaceId: self.workspaceId,
            MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create(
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
}
