public import Mixpanel_Types

extension Mixpanel.Path {
    public struct DataRetrievals: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path {
    public var dataRetrievals: Mixpanel.Path.DataRetrievals { .init(contract: contract) }
}
