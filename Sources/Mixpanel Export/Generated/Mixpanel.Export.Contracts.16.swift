public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie {
    public struct Pipeline: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie {
    public var pipeline: Mixpanel.Export.Path.Nessie.Pipeline { .init(contract: contract) }
}
