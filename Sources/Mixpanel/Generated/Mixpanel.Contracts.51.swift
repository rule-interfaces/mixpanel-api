public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public struct Groups: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public var groups: Mixpanel.Path.Project.WarehouseSources.Imports.Groups { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports.Groups {
    public func create(
        warehouseSourceId: Int64,
        tableParams: JSON,
        groupKey: String,
        groupIdColumn: String,
        syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode,
        runEvery: Int64? = nil,
        insertTimeColumnName: String? = nil,
        jsonPropertiesColumnName: String? = nil,
        propertyMappings: [String: String]? = nil,
        databricksParams: Mixpanel.DatabricksParams? = nil
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Reply.Create {
        try await self.contract.projects.warehouseSources.imports.groups.create(
            projectId: self.projectId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create(
                warehouseSourceId: warehouseSourceId,
                tableParams: tableParams,
                groupKey: groupKey,
                groupIdColumn: groupIdColumn,
                syncMode: syncMode,
                runEvery: runEvery,
                insertTimeColumnName: insertTimeColumnName,
                jsonPropertiesColumnName: jsonPropertiesColumnName,
                propertyMappings: propertyMappings,
                databricksParams: databricksParams
            )
        )
    }
}
