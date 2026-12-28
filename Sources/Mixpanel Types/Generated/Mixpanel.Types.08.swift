public import JSON

extension Mixpanel {
    public enum DeleteFeatureFlagResponse: Hashable, Sendable, JSON.Coded {
        indirect case deleteFeatureFlagApiResponse(Mixpanel.DeleteFeatureFlagApiResponse)
        indirect case managementApiErrorResponse(Mixpanel.ManagementApiErrorResponse)
        case other(JSON)
    }
}

extension Mixpanel.DeleteFeatureFlagResponse {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("error") { return .managementApiErrorResponse(try Mixpanel.ManagementApiErrorResponse.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("ok") { return .deleteFeatureFlagApiResponse(try Mixpanel.DeleteFeatureFlagApiResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deleteFeatureFlagApiResponse(let value): try Mixpanel.DeleteFeatureFlagApiResponse.coder.json(value)
                case .managementApiErrorResponse(let value): try Mixpanel.ManagementApiErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
