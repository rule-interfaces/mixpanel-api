public import Coder
public import IETF_RFC_3339
public import Mixpanel_Types

extension Mixpanel.Path.Organization {
    public struct ServiceAccounts: Sendable {
        package let contract: MixpanelContracts.API
        package let organizationId: Int64
    }
}

extension Mixpanel.Path.Organization {
    public var serviceAccounts: Mixpanel.Path.Organization.ServiceAccounts { .init(contract: contract, organizationId: organizationId) }
}

extension Mixpanel.Path.Organization.ServiceAccounts {
    public func list() async throws(Mixpanel.Failure) -> Mixpanel.ListServiceAccountsResponse { try await self.contract.organizations.serviceAccounts.list(organizationId: self.organizationId) }

    public func create(
        username: String,
        role: MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Role? = nil,
        expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        projects: [MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects]? = nil
    ) async throws(Mixpanel.Failure) -> Mixpanel.CreateServiceAccountResponse {
        try await self.contract.organizations.serviceAccounts.create(
            organizationId: self.organizationId,
            MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create(username: username, role: role, expires: expires, projects: projects)
        )
    }
}
