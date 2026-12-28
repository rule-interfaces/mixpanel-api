public import JSON
public import Mixpanel_Types

extension Mixpanel.Path.Organization {
    public struct ServiceAccount: Sendable {
        package let contract: MixpanelContracts.API
        package let organizationId: Int64
        package let serviceAccountId: Int64
    }
}

extension Mixpanel.Path.Organization {
    public func serviceAccount(_ serviceAccountId: Int64) -> Mixpanel.Path.Organization.ServiceAccount {
        .init(contract: contract, organizationId: organizationId, serviceAccountId: serviceAccountId)
    }
}

extension Mixpanel.Path.Organization.ServiceAccount {
    public func get() async throws(Mixpanel.Failure) -> Mixpanel.ServiceAccountRead {
        try await self.contract.organizations.serviceAccounts.get(organizationId: self.organizationId, serviceAccountId: self.serviceAccountId)
    }

    public func delete() async throws(Mixpanel.Failure) -> JSON {
        try await self.contract.organizations.serviceAccounts.delete(organizationId: self.organizationId, serviceAccountId: self.serviceAccountId)
    }
}
