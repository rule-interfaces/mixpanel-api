public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Segmentation: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var segmentation: Mixpanel.Query.Path.Segmentation { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Segmentation {
    public func get(
        projectId: Int64,
        event: String,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil,
        on: String? = nil,
        unit: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.Unit? = nil,
        interval: Int64? = nil,
        where: String? = nil,
        limit: Int64? = nil,
        type: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.TypeValue? = nil,
        format: String? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Reply.Get {
        try await self.contract.segmentation.get(
            MixpanelQueryContracts.API.Segmentation.Request.GetQuery(
                projectId: projectId,
                event: event,
                fromDate: fromDate,
                toDate: toDate,
                workspaceId: workspaceId,
                on: on,
                unit: unit,
                interval: interval,
                where: `where`,
                limit: limit,
                type: type,
                format: format
            )
        )
    }
}
