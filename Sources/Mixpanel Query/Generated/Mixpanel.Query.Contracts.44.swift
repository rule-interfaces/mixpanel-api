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
    public func query(_ query: MixpanelQueryContracts.API.Jql.Request.Query2, _ request: MixpanelQueryContracts.API.Jql.Request.Query) async throws(Mixpanel.Query.Failure) -> [JSON] {
        try await self.contract.jql.query(query, request)
    }
}
