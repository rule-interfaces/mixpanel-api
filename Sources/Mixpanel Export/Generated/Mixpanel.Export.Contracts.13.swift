public import Mixpanel_Export_Types

extension Mixpanel.Export {
    public struct Path: Sendable {
        package let contract: MixpanelExportContracts.API

        public init(_ api: MixpanelExportContracts.API) { contract = api }
    }
}
