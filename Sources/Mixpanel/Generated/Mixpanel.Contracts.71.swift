public import Mixpanel_Types

extension Mixpanel.Path.Organization.ServiceAccounts {
    public struct AddToProject: Sendable {
        package let contract: MixpanelContracts.API
        package let organizationId: Int64
    }
}

extension Mixpanel.Path.Organization.ServiceAccounts {
    public var addToProject: Mixpanel.Path.Organization.ServiceAccounts.AddToProject { .init(contract: contract, organizationId: organizationId) }
}

extension Mixpanel.Path.Organization.ServiceAccounts.AddToProject {
    public func create(
        projects: [MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects],
        serviceAccountIds: [Int64]
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Reply.Create {
        try await self.contract.organizations.serviceAccounts.addToProject.create(
            organizationId: self.organizationId,
            MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create(projects: projects, serviceAccountIds: serviceAccountIds)
        )
    }
}
