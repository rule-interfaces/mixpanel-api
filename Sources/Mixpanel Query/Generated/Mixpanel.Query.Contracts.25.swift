public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Funnels: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var funnels: Mixpanel.Query.Path.Funnels { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Funnels {
    public func get(
        projectId: Int64,
        funnelId: Int64,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil,
        length: Int64? = nil,
        lengthUnit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.LengthUnit? = nil,
        interval: Int64? = nil,
        unit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.Unit? = nil,
        on: String? = nil,
        where: String? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Funnels.Reply.Get {
        try await self.contract.funnels.get(
            MixpanelQueryContracts.API.Funnels.Request.GetQuery(
                projectId: projectId,
                funnelId: funnelId,
                fromDate: fromDate,
                toDate: toDate,
                workspaceId: workspaceId,
                length: length,
                lengthUnit: lengthUnit,
                interval: interval,
                unit: unit,
                on: on,
                where: `where`,
                limit: limit
            )
        )
    }
}
