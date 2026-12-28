public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Schemas: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project {
    public var schemas: Mixpanel.Path.Project.Schemas { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.Schemas {
    public func list() async throws(Mixpanel.Failure) -> Mixpanel.ListSchemasResponse { try await self.contract.projects.schemas.list(projectId: self.projectId) }

    public func create(entries: [Mixpanel.SchemaEntry], truncate: Bool? = nil) async throws(Mixpanel.Failure) -> Mixpanel.BatchUploadSchemasResponse {
        try await self.contract.projects.schemas.create(projectId: self.projectId, MixpanelContracts.API.Projects.Schemas.Request.Create(entries: entries, truncate: truncate))
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.DeleteSchemasResponse { try await self.contract.projects.schemas.delete(projectId: self.projectId) }
}
