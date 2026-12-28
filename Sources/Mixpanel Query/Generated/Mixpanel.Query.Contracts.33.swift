public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Stream: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var stream: Mixpanel.Query.Path.Stream { .init(contract: contract) }
}
