public import JSON

extension Mixpanel {
    public enum ListFeatureFlagResponse: Hashable, Sendable, JSON.Coded {
        indirect case listFeatureFlagApiResponse(Mixpanel.ListFeatureFlagApiResponse)
        indirect case managementApiErrorResponse(Mixpanel.ManagementApiErrorResponse)
        case other(JSON)
    }
}

extension Mixpanel.ListFeatureFlagResponse {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("error") { return .managementApiErrorResponse(try Mixpanel.ManagementApiErrorResponse.coder.parse(json: json)) }
                if json.isObject && Mixpanel.has(json, ["status", "results"]) { return .listFeatureFlagApiResponse(try Mixpanel.ListFeatureFlagApiResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listFeatureFlagApiResponse(let value): try Mixpanel.ListFeatureFlagApiResponse.coder.json(value)
                case .managementApiErrorResponse(let value): try Mixpanel.ManagementApiErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
