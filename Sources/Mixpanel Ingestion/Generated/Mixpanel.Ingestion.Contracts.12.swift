public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct Engage: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var engage: Mixpanel.Ingestion.Path.Engage { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Engage {
    public func set(
        _ query: MixpanelIngestionContracts.API.Engage.Request.SetQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.SetBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.set(query, request)
    }

    public func setOnce(
        _ query: MixpanelIngestionContracts.API.Engage.Request.SetOnceQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.SetOnceBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.setOnce(query, request)
    }

    public func add(
        _ query: MixpanelIngestionContracts.API.Engage.Request.AddQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.AddBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.add(query, request)
    }

    public func union(
        _ query: MixpanelIngestionContracts.API.Engage.Request.UnionQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.UnionBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.union(query, request)
    }

    public func append(
        _ query: MixpanelIngestionContracts.API.Engage.Request.AppendQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.AppendBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.append(query, request)
    }

    public func remove(
        _ query: MixpanelIngestionContracts.API.Engage.Request.RemoveQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.RemoveBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.remove(query, request)
    }

    public func unset(
        _ query: MixpanelIngestionContracts.API.Engage.Request.UnsetQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.UnsetBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.unset(query, request)
    }

    public func batch(_ query: MixpanelIngestionContracts.API.Engage.Request.BatchQuery, _ request: String) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.batch(query, request)
    }

    public func delete(
        _ query: MixpanelIngestionContracts.API.Engage.Request.DeleteQuery,
        _ request: [MixpanelIngestionContracts.API.Engage.Request.DeleteBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> String {
        try await self.contract.engage.delete(query, request)
    }
}
