public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct Track: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var track: Mixpanel.Ingestion.Path.Track { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Track {
    public func create(
        _ query: MixpanelIngestionContracts.API.Track.Request.CreateQuery,
        _ request: [MixpanelIngestionContracts.API.Track.Request.CreateBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.track.create(query, request)
    }

    public func createIdentity(data: String, strict: Int64? = nil) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.track.createIdentity(MixpanelIngestionContracts.API.Track.Request.CreateIdentity(data: data, strict: strict))
    }

    public func createAlias(data: String, strict: Int64? = nil) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.track.createAlias(MixpanelIngestionContracts.API.Track.Request.CreateAlias(data: data, strict: strict))
    }
}
