public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport {
    public struct History: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let importId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport {
    public var history: Mixpanel.Path.Project.WarehouseSources.WarehouseImport.History { .init(contract: contract, projectId: projectId, importId: importId) }
}

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport.History {
    public func list() async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Reply.List {
        try await self.contract.projects.warehouseSources.imports.history.list(projectId: self.projectId, importId: self.importId)
    }
}
