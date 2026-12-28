public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Events {
    public struct Top: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Events {
    public var top: Mixpanel.Query.Path.Events.Top { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events.Top {
    public func get(
        projectId: Int64,
        type: MixpanelQueryContracts.API.Events.Top.Request.GetQuery.TypeValue,
        workspaceId: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Top.Reply.Get {
        try await self.contract.events.top.get(MixpanelQueryContracts.API.Events.Top.Request.GetQuery(projectId: projectId, type: type, workspaceId: workspaceId, limit: limit))
    }
}
