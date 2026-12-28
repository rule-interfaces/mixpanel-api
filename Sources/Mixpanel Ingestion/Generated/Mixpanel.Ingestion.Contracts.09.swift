public import Mixpanel_Ingestion_Types

extension Mixpanel.Ingestion {
    public struct Path: Sendable {
        package let contract: MixpanelIngestionContracts.API

        public init(_ api: MixpanelIngestionContracts.API) { contract = api }
    }
}
