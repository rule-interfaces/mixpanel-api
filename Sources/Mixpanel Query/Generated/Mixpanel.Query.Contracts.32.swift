public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Segmentation {
    public struct Average: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Segmentation {
    public var average: Mixpanel.Query.Path.Segmentation.Average { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Segmentation.Average {
    public func get(
        projectId: Int64,
        event: String,
        fromDate: String,
        toDate: String,
        on: String,
        workspaceId: Int64? = nil,
        unit: MixpanelQueryContracts.API.Segmentation.Average.Request.GetQuery.Unit? = nil,
        where: String? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Average.Reply.Get {
        try await self.contract.segmentation.average.get(
            MixpanelQueryContracts.API.Segmentation.Average.Request.GetQuery(
                projectId: projectId,
                event: event,
                fromDate: fromDate,
                toDate: toDate,
                on: on,
                workspaceId: workspaceId,
                unit: unit,
                where: `where`
            )
        )
    }
}
