public import Mixpanel_Types

extension Mixpanel.Path.Project {
    public struct ServiceAccounts: Sendable {
        package let contract: MixpanelContracts.API
        package let projectId: Int64
    }
}

extension Mixpanel.Path.Project {
    public var serviceAccounts: Mixpanel.Path.Project.ServiceAccounts { .init(contract: contract, projectId: projectId) }
}

extension Mixpanel.Path.Project.ServiceAccounts {
    public func list() async throws(Mixpanel.Failure) -> Mixpanel.ListServiceAccountsForProjectResponse { try await self.contract.projects.serviceAccounts.list(projectId: self.projectId) }
}
