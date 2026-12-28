public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Organizations: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path {
    public var organizations: Mixpanel.Path.Organizations { .init(contract: contract) }
}
