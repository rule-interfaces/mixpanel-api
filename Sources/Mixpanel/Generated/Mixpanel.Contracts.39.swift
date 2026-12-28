public import Mixpanel_Types

extension Mixpanel.Path.DataDeletions {
    public struct Tracking: Sendable {
        package let contract: MixpanelContracts.API
        package let trackingId: String
    }
}

extension Mixpanel.Path.DataDeletions {
    public func tracking(_ trackingId: String) -> Mixpanel.Path.DataDeletions.Tracking { .init(contract: contract, trackingId: trackingId) }
}

extension Mixpanel.Path.DataDeletions.Tracking {
    public func get(token: String) async throws(Mixpanel.Failure) -> Mixpanel.CheckDeletionResponse {
        try await self.contract.dataDeletions.v3.get(trackingId: self.trackingId, MixpanelContracts.API.DataDeletions.V3.Request.GetQuery(token: token))
    }

    public func delete(token: String) async throws(Mixpanel.Failure) {
        try await self.contract.dataDeletions.v3.delete(trackingId: self.trackingId, MixpanelContracts.API.DataDeletions.V3.Request.DeleteQuery(token: token))
    }
}
