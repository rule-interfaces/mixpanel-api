public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path {
    public struct Flags: Sendable {
        package let contract: MixpanelIngestionContracts.API
    }
}

extension Mixpanel.Ingestion.Path {
    public var flags: Mixpanel.Ingestion.Path.Flags { .init(contract: contract) }
}

extension Mixpanel.Ingestion.Path.Flags {
    public func get(context: String, token: String? = nil, projectId: String? = nil) async throws(Mixpanel.Ingestion.Failure) -> Mixpanel.Ingestion.EvaluateFlagsResponse {
        try await self.contract.flags.get(MixpanelIngestionContracts.API.Flags.Request.GetQuery(context: context, token: token, projectId: projectId))
    }
}
