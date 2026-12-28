public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Events.Properties {
    public struct Top: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Events.Properties {
    public var top: Mixpanel.Query.Path.Events.Properties.Top { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events.Properties.Top {
    public func get(
        projectId: Int64,
        event: String,
        workspaceId: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> [String: MixpanelQueryContracts.API.Events.Properties.Top.Reply.Get] {
        try await self.contract.events.properties.top.get(MixpanelQueryContracts.API.Events.Properties.Top.Request.GetQuery(projectId: projectId, event: event, workspaceId: workspaceId, limit: limit))
    }
}
