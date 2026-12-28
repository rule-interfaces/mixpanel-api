public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Funnels {
    public struct List: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Funnels {
    public var list: Mixpanel.Query.Path.Funnels.List { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Funnels.List {
    public func get(projectId: Int64, workspaceId: Int64? = nil) async throws(Mixpanel.Query.Failure) -> [MixpanelQueryContracts.API.Funnels.List.Reply.Get] {
        try await self.contract.funnels.list.get(MixpanelQueryContracts.API.Funnels.List.Request.GetQuery(projectId: projectId, workspaceId: workspaceId))
    }
}
