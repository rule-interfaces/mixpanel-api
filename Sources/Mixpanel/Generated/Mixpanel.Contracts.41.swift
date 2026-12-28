public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Project: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path {
    public func project(_ projectId: Int64) -> Mixpanel.Path.Project { .init(contract: contract, projectId: projectId) }
}
