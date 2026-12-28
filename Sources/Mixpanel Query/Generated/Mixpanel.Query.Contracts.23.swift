public import Mixpanel_Query_Types

extension Mixpanel.Query {
    public struct Path: Sendable {
        package let contract: MixpanelQueryContracts.API

        public init(_ api: MixpanelQueryContracts.API) { contract = api }
    }
}
