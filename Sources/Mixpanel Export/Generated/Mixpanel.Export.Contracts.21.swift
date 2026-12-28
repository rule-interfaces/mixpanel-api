public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Pause: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var pause: Mixpanel.Export.Path.Nessie.Pipeline.Pause { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Pause {
    public func create(name: String, projectId: Double? = nil) async throws(Mixpanel.Export.Failure) {
        try await self.contract.nessie.pipeline.pause.create(MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request.Create(name: name, projectId: projectId))
    }
}
