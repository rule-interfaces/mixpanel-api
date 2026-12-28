public import HTTP
public import HTTP_Router_Stream
public import Mixpanel_Export_Types

extension Mixpanel.Export.Path {
    public struct Export: Sendable {
        package let contract: MixpanelExportContracts.API
    }
}

extension Mixpanel.Export.Path {
    public var export: Mixpanel.Export.Path.Export { .init(contract: contract) }
}

extension Mixpanel.Export.Path.Export {
    public func get(
        fromDate: String,
        toDate: String,
        projectId: Int64? = nil,
        limit: Int64? = nil,
        event: String? = nil,
        where: String? = nil,
        timeInMs: Bool? = nil
    ) async throws(Mixpanel.Export.Failure) -> HTTP.Stream<Mixpanel.Export.ExportedEvent, Mixpanel.Export.Failure> {
        try await self.contract.export.get(
            MixpanelExportContracts.API.Export.Request.GetQuery(fromDate: fromDate, toDate: toDate, projectId: projectId, limit: limit, event: event, where: `where`, timeInMs: timeInMs)
        )
    }
}
