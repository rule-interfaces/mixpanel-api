public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Retention: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var retention: Mixpanel.Query.Path.Retention { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Retention {
    public func get(
        projectId: Int64,
        fromDate: String,
        toDate: String,
        workspaceId: Int64? = nil,
        retentionType: MixpanelQueryContracts.API.Retention.Request.GetQuery.RetentionType? = nil,
        bornEvent: String? = nil,
        event: String? = nil,
        bornWhere: String? = nil,
        where: String? = nil,
        interval: Int64? = nil,
        intervalCount: Int64? = nil,
        unit: MixpanelQueryContracts.API.Retention.Request.GetQuery.Unit? = nil,
        unboundedRetention: Bool? = nil,
        on: String? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> [String: MixpanelQueryContracts.API.Retention.Reply.Get] {
        try await self.contract.retention.get(
            MixpanelQueryContracts.API.Retention.Request.GetQuery(
                projectId: projectId,
                fromDate: fromDate,
                toDate: toDate,
                workspaceId: workspaceId,
                retentionType: retentionType,
                bornEvent: bornEvent,
                event: event,
                bornWhere: bornWhere,
                where: `where`,
                interval: interval,
                intervalCount: intervalCount,
                unit: unit,
                unboundedRetention: unboundedRetention,
                on: on,
                limit: limit
            )
        )
    }
}
