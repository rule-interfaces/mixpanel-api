public import Mixpanel_Types

extension Mixpanel.Path {
    public struct Organization: Sendable {
        package let contract: MixpanelContracts.API
        package let organizationId: Int64
    }
}

extension Mixpanel.Path {
    public func organization(_ organizationId: Int64) -> Mixpanel.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}
