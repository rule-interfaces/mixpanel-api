public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Schema: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let entityType: String
        package let name: String
    }
}

extension Mixpanel.Path.Project {
    public func schema(_ entityType: String, _ name: String) -> Mixpanel.Path.Project.Schema { .init(contract: contract, projectId: projectId, entityType: entityType, name: name) }
}

extension Mixpanel.Path.Project.Schema {
    public func get() async throws(Mixpanel.Failure) -> Mixpanel.Schema { try await self.contract.projects.schemas.get(projectId: self.projectId, entityType: self.entityType, name: self.name) }

    public func update(
        description: String? = nil,
        properties: [String: MixpanelContracts.API.Projects.Schemas.Request.Update.Properties]? = nil,
        metadata: MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.UploadSchemasResponse {
        try await self.contract.projects.schemas.update(
            projectId: self.projectId,
            entityType: self.entityType,
            name: self.name,
            MixpanelContracts.API.Projects.Schemas.Request.Update(description: description, properties: properties, metadata: metadata)
        )
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse {
        try await self.contract.projects.schemas.delete(projectId: self.projectId, entityType: self.entityType, name: self.name)
    }
}
