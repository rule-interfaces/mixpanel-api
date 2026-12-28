public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Cancel: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var cancel: Mixpanel.Export.Path.Nessie.Pipeline.Cancel { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Cancel {
    public func create(name: String, projectId: Double? = nil) async throws(Mixpanel.Export.Failure) {
        try await self.contract.nessie.pipeline.cancel.create(MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Request.Create(name: name, projectId: projectId))
    }
}
