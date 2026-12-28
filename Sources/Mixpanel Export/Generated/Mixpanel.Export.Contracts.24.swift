public import JSON
public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Timeline: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var timeline: Mixpanel.Export.Path.Nessie.Pipeline.Timeline { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Timeline {
    public func get(projectId: Int64, name: String? = nil) async throws(Mixpanel.Export.Failure) -> JSON {
        try await self.contract.nessie.pipeline.timeline.get(MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request.GetQuery(projectId: projectId, name: name))
    }
}
