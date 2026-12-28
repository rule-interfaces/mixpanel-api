public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Events {
    public struct Properties: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Events {
    public var properties: Mixpanel.Query.Path.Events.Properties { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events.Properties {
    public func get(
        projectId: Int64,
        event: String,
        name: String,
        type: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.TypeValue,
        unit: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Unit,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil,
        values: [String]? = nil,
        interval: Int64? = nil,
        format: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Format? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Properties.Reply.Get {
        try await self.contract.events.properties.get(
            MixpanelQueryContracts.API.Events.Properties.Request.GetQuery(
                projectId: projectId,
                event: event,
                name: name,
                type: type,
                unit: unit,
                fromDate: fromDate,
                toDate: toDate,
                workspaceId: workspaceId,
                values: values,
                interval: interval,
                format: format,
                limit: limit
            )
        )
    }
}
