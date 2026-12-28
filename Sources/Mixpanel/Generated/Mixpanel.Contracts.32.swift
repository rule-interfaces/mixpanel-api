public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Projects: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path {
    public var projects: Mixpanel.Path.Projects { .init(contract: contract) }
}
