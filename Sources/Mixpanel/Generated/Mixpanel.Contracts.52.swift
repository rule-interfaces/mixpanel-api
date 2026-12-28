public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public struct LookupTable: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public var lookupTable: Mixpanel.Path.Project.WarehouseSources.Imports.LookupTable { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports.LookupTable {
    public func create(
        warehouseSourceId: Int64,
        tableParams: JSON,
        mixpanelProperty: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty,
        propertyKeyColumnName: String,
        syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode,
        runEvery: Int64? = nil,
        databricksParams: Mixpanel.DatabricksParams? = nil
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Reply.Create {
        try await self.contract.projects.warehouseSources.imports.lookupTable.create(
            projectId: self.projectId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create(
                warehouseSourceId: warehouseSourceId,
                tableParams: tableParams,
                mixpanelProperty: mixpanelProperty,
                propertyKeyColumnName: propertyKeyColumnName,
                syncMode: syncMode,
                runEvery: runEvery,
                databricksParams: databricksParams
            )
        )
    }
}
