public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public struct EventStream: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public var eventStream: Mixpanel.Path.Project.WarehouseSources.Imports.EventStream { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports.EventStream {
    public func create(
        warehouseSourceId: Int64,
        tableParams: JSON,
        timeColumnName: String,
        syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode,
        eventName: String? = nil,
        eventColumnName: String? = nil,
        userColumnName: String? = nil,
        companyColumnName: String? = nil,
        deviceColumnName: String? = nil,
        jsonPropertiesColumnName: String? = nil,
        insertIdColumnName: String? = nil,
        runEvery: Int64? = nil,
        insertTimeColumnName: String? = nil,
        propertyMappings: [String: String]? = nil,
        databricksParams: Mixpanel.DatabricksParams? = nil
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Reply.Create {
        try await self.contract.projects.warehouseSources.imports.eventStream.create(
            projectId: self.projectId,
            MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create(
                warehouseSourceId: warehouseSourceId,
                tableParams: tableParams,
                timeColumnName: timeColumnName,
                syncMode: syncMode,
                eventName: eventName,
                eventColumnName: eventColumnName,
                userColumnName: userColumnName,
                companyColumnName: companyColumnName,
                deviceColumnName: deviceColumnName,
                jsonPropertiesColumnName: jsonPropertiesColumnName,
                insertIdColumnName: insertIdColumnName,
                runEvery: runEvery,
                insertTimeColumnName: insertTimeColumnName,
                propertyMappings: propertyMappings,
                databricksParams: databricksParams
            )
        )
    }
}
