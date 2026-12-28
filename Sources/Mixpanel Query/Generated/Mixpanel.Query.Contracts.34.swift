public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Stream {
    public struct Query: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Stream {
    public var query: Mixpanel.Query.Path.Stream.Query { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Stream.Query {
    public func get(
        projectId: Int64,
        distinctIds: String,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Stream.Query.Reply.Get {
        try await self.contract.stream.query.get(
            MixpanelQueryContracts.API.Stream.Query.Request.GetQuery(projectId: projectId, distinctIds: distinctIds, fromDate: fromDate, toDate: toDate, workspaceId: workspaceId)
        )
    }
}
