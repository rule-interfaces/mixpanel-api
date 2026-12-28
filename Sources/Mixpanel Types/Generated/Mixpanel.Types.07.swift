public import JSON

extension Mixpanel {
    public enum SingleFeatureFlagResponse: Hashable, Sendable, JSON.Coded {
        indirect case singleFeatureFlagApiResponse(Mixpanel.SingleFeatureFlagApiResponse)
        indirect case managementApiErrorResponse(Mixpanel.ManagementApiErrorResponse)
        case other(JSON)
    }
}

extension Mixpanel.SingleFeatureFlagResponse {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("error") { return .managementApiErrorResponse(try Mixpanel.ManagementApiErrorResponse.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("ok") { return .singleFeatureFlagApiResponse(try Mixpanel.SingleFeatureFlagApiResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .singleFeatureFlagApiResponse(let value): try Mixpanel.SingleFeatureFlagApiResponse.coder.json(value)
                case .managementApiErrorResponse(let value): try Mixpanel.ManagementApiErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
