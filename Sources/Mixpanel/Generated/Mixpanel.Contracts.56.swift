public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Annotation: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
        package let annotationId: Double
    }
}

extension Mixpanel.Path.Project {
    public func annotation(_ annotationId: Double) -> Mixpanel.Path.Project.Annotation { .init(contract: contract, projectId: projectId, annotationId: annotationId) }
}

extension Mixpanel.Path.Project.Annotation {
    public func get() async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse {
        try await self.contract.projects.annotations.get(projectId: self.projectId, annotationId: self.annotationId)
    }

    public func update(description: String? = nil, tags: [Double]? = nil) async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse {
        try await self.contract.projects.annotations.update(
            projectId: self.projectId,
            annotationId: self.annotationId,
            MixpanelContracts.API.Projects.Annotations.Request.Update(description: description, tags: tags)
        )
    }

    public func delete() async throws(Mixpanel.Failure) -> Mixpanel.DeleteAnnotationsResponse {
        try await self.contract.projects.annotations.delete(projectId: self.projectId, annotationId: self.annotationId)
    }
}
