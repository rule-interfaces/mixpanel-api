public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct Import: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var `import`: Mixpanel.Ingestion.Path.Import { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Import {
    public func create(
        _ query: MixpanelIngestionContracts.API.Import.Request.CreateQuery,
        _ request: [MixpanelIngestionContracts.API.Import.Request.CreateBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.Import.Reply.Create {
        try await self.contract.`import`.create(query, request)
    }

    public func merge(
        _ query: MixpanelIngestionContracts.API.Import.Request.MergeQuery,
        _ request: [MixpanelIngestionContracts.API.Import.Request.MergeBody]
    ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.Import.Reply.Merge {
        try await self.contract.`import`.merge(query, request)
    }
}
