public import Mixpanel_Types

extension Mixpanel.Path.DataDeletions {
    public struct V3: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path.DataDeletions {
    public var v3: Mixpanel.Path.DataDeletions.V3 { .init(contract: contract) }
}

extension Mixpanel.Path.DataDeletions.V3 {
    public func create(
        _ query: MixpanelContracts.API.DataDeletions.V3.Request.CreateQuery,
        _ request: MixpanelContracts.API.DataDeletions.V3.Request.Create
    ) async throws(Mixpanel.Failure) -> Mixpanel.JobCreated {
        try await self.contract.dataDeletions.v3.create(query, request)
    }
}
