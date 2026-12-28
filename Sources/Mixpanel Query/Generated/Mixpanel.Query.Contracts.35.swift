public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Cohorts: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var cohorts: Mixpanel.Query.Path.Cohorts { .init(contract: contract) }
}
