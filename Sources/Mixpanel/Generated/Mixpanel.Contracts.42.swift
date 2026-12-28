public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct Annotations: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project {
    public var annotations: Mixpanel.Path.Project.Annotations { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.Annotations {
    public func list(fromDate: String? = nil, toDate: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.ListAnnotationsResponse {
        try await self.contract.projects.annotations.list(projectId: self.projectId, MixpanelContracts.API.Projects.Annotations.Request.ListQuery(fromDate: fromDate, toDate: toDate))
    }

    public func create(date: String? = nil, description: String? = nil, tags: [Double]? = nil) async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse {
        try await self.contract.projects.annotations.create(projectId: self.projectId, MixpanelContracts.API.Projects.Annotations.Request.Create(date: date, description: description, tags: tags))
    }
}
