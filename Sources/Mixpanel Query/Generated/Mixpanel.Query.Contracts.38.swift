public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Events: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var events: Mixpanel.Query.Path.Events { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events {
    public func get(
        projectId: Int64,
        event: String,
        type: MixpanelQueryContracts.API.Events.Request.GetQuery.TypeValue,
        unit: MixpanelQueryContracts.API.Events.Request.GetQuery.Unit,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil,
        interval: Int64? = nil,
        format: MixpanelQueryContracts.API.Events.Request.GetQuery.Format? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Reply.Get {
        try await self.contract.events.get(
            MixpanelQueryContracts.API.Events.Request.GetQuery(
                projectId: projectId,
                event: event,
                type: type,
                unit: unit,
                fromDate: fromDate,
                toDate: toDate,
                workspaceId: workspaceId,
                interval: interval,
                format: format
            )
        )
    }
}
