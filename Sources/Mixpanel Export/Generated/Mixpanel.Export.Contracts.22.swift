public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Resume: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var resume: Mixpanel.Export.Path.Nessie.Pipeline.Resume { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Resume {
    public func create(name: String, projectId: Double? = nil) async throws(Mixpanel.Export.Failure) {
        try await self.contract.nessie.pipeline.resume.create(MixpanelExportContracts.API.Nessie.Pipeline.Resume.Request.Create(name: name, projectId: projectId))
    }
}
