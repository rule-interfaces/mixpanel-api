public import Mixpanel_Types

extension Mixpanel.Path {
    public struct DataDeletions: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path {
    public var dataDeletions: Mixpanel.Path.DataDeletions { .init(contract: contract) }
}
