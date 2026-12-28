public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Insights: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var insights: Mixpanel.Query.Path.Insights { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Insights {
    public func get(projectId: Int64, bookmarkId: Int64, workspaceId: Int64? = nil) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Insights.Reply.Get {
        try await self.contract.insights.get(MixpanelQueryContracts.API.Insights.Request.GetQuery(projectId: projectId, bookmarkId: bookmarkId, workspaceId: workspaceId))
    }
}
