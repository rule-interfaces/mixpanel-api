public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Workspace: Sendable {
        package let contract: MixpanelContracts.API
        package let workspaceId: Int64
    }
}

extension Mixpanel.Path {
    public func workspace(_ workspaceId: Int64) -> Mixpanel.Path.Workspace { .init(contract: contract, workspaceId: workspaceId) }
}
