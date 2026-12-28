public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path.Flags {
    public struct Definitions: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path.Flags {
    public var definitions: Mixpanel.Ingestion.Path.Flags.Definitions { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Flags.Definitions {
    public func get(token: String? = nil, projectId: String? = nil) async throws(Mixpanel.Ingestion.Failure) -> Mixpanel.Ingestion.FlagDefinitionsResponse {
        try await self.contract.flags.definitions.get(MixpanelIngestionContracts.API.Flags.Definitions.Request.GetQuery(token: token, projectId: projectId))
    }
}
