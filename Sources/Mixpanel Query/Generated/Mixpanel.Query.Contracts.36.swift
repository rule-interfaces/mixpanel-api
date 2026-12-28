public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Cohorts {
    public struct List: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Cohorts {
    public var list: Mixpanel.Query.Path.Cohorts.List { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Cohorts.List {
    public func get(projectId: Int64, workspaceId: Int64? = nil) async throws(Mixpanel.Query.Failure) -> [MixpanelQueryContracts.API.Cohorts.List.Reply.Get] {
        try await self.contract.cohorts.list.get(MixpanelQueryContracts.API.Cohorts.List.Request.GetQuery(projectId: projectId, workspaceId: workspaceId))
    }
}
