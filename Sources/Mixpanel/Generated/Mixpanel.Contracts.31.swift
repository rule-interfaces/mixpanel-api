public import Mixpanel_Types

extension Mixpanel {
    public struct Path: Sendable {
        package let contract: MixpanelContracts.API

        public init(_ api: MixpanelContracts.API) { contract = api }
    }
}
