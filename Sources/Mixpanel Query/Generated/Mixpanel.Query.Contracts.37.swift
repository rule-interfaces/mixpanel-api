public import Mixpanel_Query_Types

extension Mixpanel.Query.Path {
    public struct Engage: Sendable {
        package let contract: MixpanelQueryContracts.API
    }
}

extension Mixpanel.Query.Path {
    public var engage: Mixpanel.Query.Path.Engage { .init(contract: contract) }
}

extension Mixpanel.Query.Path.Engage {
    public func query(
        projectId: Int64,
        workspaceId: Int64? = nil,
        distinctId: String? = nil,
        distinctIds: String? = nil,
        dataGroupId: String? = nil,
        where: String? = nil,
        outputProperties: [String]? = nil,
        sessionId: String? = nil,
        page: Int64? = nil,
        behaviors: Int64? = nil,
        asOfTimestamp: Int64? = nil,
        filterByCohort: String? = nil,
        includeAllUsers: Bool? = nil
    ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Engage.Reply.Query {
        try await self.contract.engage.query(
            MixpanelQueryContracts.API.Engage.Request.Query2(projectId: projectId, workspaceId: workspaceId),
            MixpanelQueryContracts.API.Engage.Request.Query(
                distinctId: distinctId,
                distinctIds: distinctIds,
                dataGroupId: dataGroupId,
                where: `where`,
                outputProperties: outputProperties,
                sessionId: sessionId,
                page: page,
                behaviors: behaviors,
                asOfTimestamp: asOfTimestamp,
                filterByCohort: filterByCohort,
                includeAllUsers: includeAllUsers
            )
        )
    }
}
