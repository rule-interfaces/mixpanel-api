public import Mixpanel_Query_Types

extension Mixpanel.Query.Path.Retention {
    public struct Addiction: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path.Retention {
    public var addiction: Mixpanel.Query.Path.Retention.Addiction { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Retention.Addiction {
    public func get(
        projectId: Int64,
        fromDate: String,
        toDate: String,
        unit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.Unit,
        addictionUnit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.AddictionUnit,
        workspaceId: Int64? = nil,
        event: String? = nil,
        where: String? = nil,
        on: String? = nil,
        limit: Int64? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Retention.Addiction.Reply.Get {
        try await self.contract.retention.addiction.get(
            MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery(
                projectId: projectId,
                fromDate: fromDate,
                toDate: toDate,
                unit: unit,
                addictionUnit: addictionUnit,
                workspaceId: workspaceId,
                event: event,
                where: `where`,
                on: on,
                limit: limit
            )
        )
    }
}
