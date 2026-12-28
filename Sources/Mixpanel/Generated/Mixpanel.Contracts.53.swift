public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources {
    public struct WarehouseImport: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let importId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources {
    public func warehouseImport(_ importId: Int64) -> Mixpanel.Path.Project.WarehouseSources.WarehouseImport { .init(contract: contract, projectId: projectId, importId: importId) }
}

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport {
    public func get() async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Get {
        try await self.contract.projects.warehouseSources.imports.get(projectId: self.projectId, importId: self.importId)
    }

    public func update(
        paused: Bool,
        runEvery: Int64,
        databricksParams: Mixpanel.DatabricksParams? = nil
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Update {
        try await self.contract.projects.warehouseSources.imports.update(
            projectId: self.projectId,
            importId: self.importId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Update(paused: paused, runEvery: runEvery, databricksParams: databricksParams)
        )
    }

    public func delete(deleteData: Bool? = nil) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Delete {
        try await self.contract.projects.warehouseSources.imports.delete(
            projectId: self.projectId,
            importId: self.importId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Delete(deleteData: deleteData)
        )
    }
}
