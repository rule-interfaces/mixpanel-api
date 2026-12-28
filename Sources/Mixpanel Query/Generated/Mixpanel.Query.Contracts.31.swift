public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Segmentation {
    public struct Sum: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Segmentation {
    public var sum: Mixpanel.Query.Path.Segmentation.Sum { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Segmentation.Sum {
    public func get(
        projectId: Int64,
        event: String,
        fromDate: String,
        toDate: String,
        on: String,
        workspaceId: Int64? = nil,
        unit: MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.Unit? = nil,
        where: String? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Sum.Reply.Get {
        try await self.contract.segmentation.sum.get(
            MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery(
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
