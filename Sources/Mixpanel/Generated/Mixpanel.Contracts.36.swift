public import Mixpanel_Types

extension Mixpanel.Path.DataRetrievals {
    public struct Tracking: Sendable {
        package let contract: MixpanelContracts.API
        package let trackingId: String
    }
}

extension Mixpanel.Path.DataRetrievals {
    public func tracking(_ trackingId: String) -> Mixpanel.Path.DataRetrievals.Tracking { .init(contract: contract, trackingId: trackingId) }
}

extension Mixpanel.Path.DataRetrievals.Tracking {
    public func get(token: String) async throws(Mixpanel.Failure) -> Mixpanel.CheckRetrievalResponse {
        try await self.contract.dataRetrievals.v3.get(trackingId: self.trackingId, MixpanelContracts.API.DataRetrievals.V3.Request.GetQuery(token: token))
    }
}
