public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct WarehouseSources: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project {
    public var warehouseSources: Mixpanel.Path.Project.WarehouseSources { .init(contract: contract, projectId: projectId) }
}
