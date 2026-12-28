public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Status: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var status: Mixpanel.Export.Path.Nessie.Pipeline.Status { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Status {
    public func get(projectId: Int64, name: String, summary: String? = nil, status: [String]? = nil) async throws(Mixpanel.Export.Failure) -> Mixpanel.Export.PipelineStatusResponse {
        try await self.contract.nessie.pipeline.status.get(MixpanelExportContracts.API.Nessie.Pipeline.Status.Request.GetQuery(projectId: projectId, name: name, summary: summary, status: status))
    }
}
