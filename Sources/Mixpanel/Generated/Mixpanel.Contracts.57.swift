public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Workspace: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let workspaceId: Int64
    }
}

extension Mixpanel.Path.Project {
    public func workspace(_ workspaceId: Int64) -> Mixpanel.Path.Project.Workspace { .init(contract: contract, projectId: projectId, workspaceId: workspaceId) }
}
