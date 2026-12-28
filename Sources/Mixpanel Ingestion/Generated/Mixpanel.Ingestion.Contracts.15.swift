public import Byte
public import Coder
public import IETF_RFC_9562
public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion.Path.LookupTables {
    public struct Item: Sendable {
        package let contract: MixpanelIngestionContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Mixpanel.Ingestion.Path.LookupTables {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Mixpanel.Ingestion.Path.LookupTables.Item { .init(contract: contract, id: id) }
}

extension Mixpanel.Ingestion.Path.LookupTables.Item {
    public func replace(
        _ query: MixpanelIngestionContracts.API.LookupTables.Request.ReplaceQuery,
        _ request: [Byte]
    ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.LookupTables.Reply.Replace {
        try await self.contract.lookupTables.replace(id: self.id, query, request)
    }
}
