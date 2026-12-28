public import JSON
public import Mixpanel_Export_Types

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public struct Jobs: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path.Nessie.Pipeline {
    public var jobs: Mixpanel.Export.Path.Nessie.Pipeline.Jobs { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Nessie.Pipeline.Jobs {
    public func list(projectId: Int64) async throws(Mixpanel.Export.Failure) -> JSON {
        try await self.contract.nessie.pipeline.jobs.list(MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request.ListQuery(projectId: projectId))
    }
}
