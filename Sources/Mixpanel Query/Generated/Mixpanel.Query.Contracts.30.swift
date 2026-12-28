public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Segmentation {
    public struct Numeric: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Segmentation {
    public var numeric: Mixpanel.Query.Path.Segmentation.Numeric { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Segmentation.Numeric {
    public func get(
        projectId: Int64,
        event: String,
        fromDate: String,
        toDate: String,
        on: String,
        workspaceId: Int64? = nil,
        unit: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.Unit? = nil,
        where: String? = nil,
        type: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.TypeValue? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get {
        try await self.contract.segmentation.numeric.get(
            MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery(
                projectId: projectId,
                event: event,
                fromDate: fromDate,
                toDate: toDate,
                on: on,
                workspaceId: workspaceId,
                unit: unit,
                where: `where`,
                type: type
            )
        )
    }
}
