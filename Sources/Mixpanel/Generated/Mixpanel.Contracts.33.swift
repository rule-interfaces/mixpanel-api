public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Workspaces: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path {
    public var workspaces: Mixpanel.Path.Workspaces { .init(contract: contract) }
}
