public import JSON

extension Mixpanel {
    public enum ListExperimentResponse: Hashable, Sendable, JSON.Coded {
        indirect case listExperimentApiResponse(Mixpanel.ListExperimentApiResponse)
        indirect case experimentApiErrorResponse(Mixpanel.ExperimentApiErrorResponse)
        case other(JSON)
    }
}

extension Mixpanel.ListExperimentResponse {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("error") { return .experimentApiErrorResponse(try Mixpanel.ExperimentApiErrorResponse.coder.parse(json: json)) }
                if json.isObject && Mixpanel.has(json, ["status", "results"]) { return .listExperimentApiResponse(try Mixpanel.ListExperimentApiResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listExperimentApiResponse(let value): try Mixpanel.ListExperimentApiResponse.coder.json(value)
                case .experimentApiErrorResponse(let value): try Mixpanel.ExperimentApiErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
