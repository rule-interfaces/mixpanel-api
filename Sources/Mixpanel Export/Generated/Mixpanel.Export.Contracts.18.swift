public import JSON
public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Create: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var create: Mixpanel.Export.Path.Nessie.Pipeline.Create { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Create {
    public func create() async throws(Mixpanel.Export.Failure) -> JSON { try await self.contract.nessie.pipeline.create.create() }
}
