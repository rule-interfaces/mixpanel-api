public import Mixpanel_Types

extension Mixpanel.Path.Project.WarehouseSources {
    public struct Imports: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.WarehouseSources {
    public var imports: Mixpanel.Path.Project.WarehouseSources.Imports { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.WarehouseSources.Imports {
    public func list() async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.List {
        try await self.contract.projects.warehouseSources.imports.list(projectId: self.projectId)
    }
}
