public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Edit: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var edit: Mixpanel.Export.Path.Nessie.Pipeline.Edit { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Edit {
    public func create() async throws(Mixpanel.Export.Failure) { try await self.contract.nessie.pipeline.edit.create() }
}
