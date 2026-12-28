public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct Groups: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var groups: Mixpanel.Ingestion.Path.Groups { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Groups {
    public func set(
        _ query: MixpanelIngestionContracts.API.Groups.Request.SetQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.SetBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.set(query, request)
    }

    public func setOnce(
        _ query: MixpanelIngestionContracts.API.Groups.Request.SetOnceQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.SetOnceBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.setOnce(query, request)
    }

    public func unset(
        _ query: MixpanelIngestionContracts.API.Groups.Request.UnsetQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.UnsetBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.unset(query, request)
    }

    public func remove(
        _ query: MixpanelIngestionContracts.API.Groups.Request.RemoveQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.RemoveBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.remove(query, request)
    }

    public func union(
        _ query: MixpanelIngestionContracts.API.Groups.Request.UnionQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.UnionBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.union(query, request)
    }

    public func batch(_ query: MixpanelIngestionContracts.API.Groups.Request.BatchQuery, _ request: String) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.batch(query, request)
    }

    public func delete(
        _ query: MixpanelIngestionContracts.API.Groups.Request.DeleteQuery,
        _ request: [MixpanelIngestionContracts.API.Groups.Request.DeleteBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.groups.delete(query, request)
    }
}
