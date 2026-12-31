public import Mixpanel_Types

extension Mixpanel.Path.DataRetrievals {
    public struct V3: Sendable {
        package let contract: MixpanelContracts.API
    }
}

extension Mixpanel.Path.DataRetrievals {
    public var v3: Mixpanel.Path.DataRetrievals.V3 { .init(contract: contract) }
}

extension Mixpanel.Path.DataRetrievals.V3 {
    public func create(token: String, distinctIds: [String]? = nil, complianceType: String? = nil, disclosureType: String? = nil) async throws(Mixpanel.Failure) -> Mixpanel.JobCreated {
        try await self.contract.dataRetrievals.v3.create(
            MixpanelContracts.API.DataRetrievals.V3.Request.CreateQuery(token: token),
            MixpanelContracts.API.DataRetrievals.V3.Request.Create(distinctIds: distinctIds, complianceType: complianceType, disclosureType: disclosureType)
        )
    }
}
