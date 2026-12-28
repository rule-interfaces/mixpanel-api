public import Mixpanel_Export_Types

extension Mixpanel.Export.Path {
    public struct Nessie: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path {
    public var nessie: Mixpanel.Export.Path.Nessie { .init(contract: contract) }
}
