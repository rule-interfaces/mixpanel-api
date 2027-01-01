public import JSON
public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Jql: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var jql: Mixpanel.Query.Path.Jql { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Jql {
    public func query(projectId: Int64, script: String, workspaceId: Int64? = nil, params: String? = nil) async throws(Mixpanel.Query.Failure) -> [JSON] {
        try await self.contract.jql.query(
            MixpanelQueryContracts.API.Jql.Request.Query2(projectId: projectId, workspaceId: workspaceId),
            MixpanelQueryContracts.API.Jql.Request.Query(script: script, params: params)
        )
    }
}
