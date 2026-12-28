public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Events.Properties {
    public struct Values: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Events.Properties {
    public var values: Mixpanel.Query.Path.Events.Properties.Values { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Events.Properties.Values {
    public func list(projectId: Int64, event: String, name: String, workspaceId: Int64? = nil, limit: Int64? = nil) async throws(Mixpanel.Query.Failure) -> [String] {
        try await self.contract.events.properties.values.list(
            MixpanelQueryContracts.API.Events.Properties.Values.Request.ListQuery(projectId: projectId, event: event, name: name, workspaceId: workspaceId, limit: limit)
        )
    }
}
