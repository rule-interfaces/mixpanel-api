public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Engage: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var engage: Mixpanel.Query.Path.Engage { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Engage {
    public func query(
        _ query: MixpanelQueryContracts.API.Engage.Request.Query2,
        _ request: MixpanelQueryContracts.API.Engage.Request.Query
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Engage.Reply.Query {
        try await self.contract.engage.query(query, request)
    }
}
