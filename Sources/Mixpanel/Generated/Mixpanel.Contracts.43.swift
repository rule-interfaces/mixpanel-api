public import Mixpanel_Types

extension Mixpanel.Path.Project.Annotations {
    public struct Tags: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project.Annotations {
    public var tags: Mixpanel.Path.Project.Annotations.Tags { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.Annotations.Tags {
    public func list() async throws(Mixpanel.Failure) -> [Mixpanel.AnnotationTag] { try await self.contract.projects.annotations.tags.list(projectId: self.projectId) }

    public func create(name: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.AnnotationTag {
        try await self.contract.projects.annotations.tags.create(projectId: self.projectId, MixpanelContracts.API.Projects.Annotations.Tags.Request.Create(name: name))
    }
}
