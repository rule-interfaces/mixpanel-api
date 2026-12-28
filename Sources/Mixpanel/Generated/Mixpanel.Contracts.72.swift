public import Mixpanel_Types

extension Mixpanel.Path.Organization.ServiceAccounts {
    public struct RemoveFromProject: Sendable {
        package let contract: MixpanelContracts.API
        package let organizationId: Int64
    }
}

extension Mixpanel.Path.Organization.ServiceAccounts {
    public var removeFromProject: Mixpanel.Path.Organization.ServiceAccounts.RemoveFromProject { .init(contract: contract, organizationId: organizationId) }
}

extension Mixpanel.Path.Organization.ServiceAccounts.RemoveFromProject {
    public func create(
        projects: [MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create.Projects]
    ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Reply.Create {
        try await self.contract.organizations.serviceAccounts.removeFromProject.create(
            organizationId: self.organizationId,
            MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create(projects: projects)
        )
    }
}
