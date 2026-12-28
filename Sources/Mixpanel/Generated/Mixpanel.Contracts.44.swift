public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Workspaces: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project {
    public var workspaces: Mixpanel.Path.Project.Workspaces { .init(contract: contract, projectId: projectId) }
}
