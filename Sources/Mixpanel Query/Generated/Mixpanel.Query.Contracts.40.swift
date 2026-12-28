public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Events {
    public struct Names: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Events {
    public var names: Mixpanel.Query.Path.Events.Names { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events.Names {
    public func list(
        projectId: Int64,
        type: MixpanelQueryContracts.API.Events.Names.Request.ListQuery.TypeValue,
        workspaceId: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> [String] {
        try await self.contract.events.names.list(MixpanelQueryContracts.API.Events.Names.Request.ListQuery(projectId: projectId, type: type, workspaceId: workspaceId, limit: limit))
    }
}
