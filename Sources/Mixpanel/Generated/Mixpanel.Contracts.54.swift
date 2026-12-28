public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport {
    public struct ManualSync: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let importId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport {
    public var manualSync: Mixpanel.Path.Project.WarehouseSources.WarehouseImport.ManualSync { .init(contract: contract, projectId: projectId, importId: importId) }
}

extension Mixpanel.Path.Project.WarehouseSources.WarehouseImport.ManualSync {
    public func run(_ request: JSON) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run {
        try await self.contract.projects.warehouseSources.imports.manualSync.run(projectId: self.projectId, importId: self.importId, request)
    }
}
