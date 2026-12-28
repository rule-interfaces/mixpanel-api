public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct LookupTables: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var lookupTables: Mixpanel.Ingestion.Path.LookupTables { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.LookupTables {
    public func list(projectId: String) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.LookupTables.Reply.List {
        try await self.contract.lookupTables.list(MixpanelIngestionContracts.API.LookupTables.Request.ListQuery(projectId: projectId))
    }
}
