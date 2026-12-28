public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public struct People: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public var people: Mixpanel.Path.Project.WarehouseSources.Imports.People { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports.People {
    public func create(
        warehouseSourceId: Int64,
        tableParams: JSON,
        userColumnName: String,
        syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode,
        jsonPropertiesColumnName: String? = nil,
        runEvery: Int64? = nil,
        insertTimeColumnName: String? = nil,
        propertyMappings: [String: String]? = nil,
        databricksParams: Mixpanel.DatabricksParams? = nil
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Reply.Create {
        try await self.contract.projects.warehouseSources.imports.people.create(
            projectId: self.projectId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create(
                warehouseSourceId: warehouseSourceId,
                tableParams: tableParams,
                userColumnName: userColumnName,
                syncMode: syncMode,
                jsonPropertiesColumnName: jsonPropertiesColumnName,
                runEvery: runEvery,
                insertTimeColumnName: insertTimeColumnName,
                propertyMappings: propertyMappings,
                databricksParams: databricksParams
            )
        )
    }
}
