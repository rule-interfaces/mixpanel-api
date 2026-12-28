public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Entity: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let entityType: String
    }
}

extension Mixpanel.Path.Project {
    public func entity(_ entityType: String) -> Mixpanel.Path.Project.Entity { .init(contract: contract, projectId: projectId, entityType: entityType) }
}

extension Mixpanel.Path.Project.Entity {
    public func list(entityName: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.ListSchemasResponse {
        try await self.contract.projects.schemas.list(
            projectId: self.projectId,
            entityType: self.entityType,
            MixpanelContracts.API.Projects.Schemas.Request.ListProjectIdEntityTypeQuery(entityName: entityName)
        )
    }

    public func delete(entityName: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse {
        try await self.contract.projects.schemas.delete(
            projectId: self.projectId,
            entityType: self.entityType,
            MixpanelContracts.API.Projects.Schemas.Request.DeleteProjectIdEntityTypeQuery(entityName: entityName)
        )
    }
}
