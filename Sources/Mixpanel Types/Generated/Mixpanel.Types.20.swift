public import JSON

extension Mixpanel {
    public enum DeleteExperimentResponse: Hashable, Sendable, JSON.Coded {
        indirect case deleteExperimentApiResponse(Mixpanel.DeleteExperimentApiResponse)
        indirect case experimentApiErrorResponse(Mixpanel.ExperimentApiErrorResponse)
        case other(JSON)
    }
}

extension Mixpanel.DeleteExperimentResponse {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("error") { return .experimentApiErrorResponse(try Mixpanel.ExperimentApiErrorResponse.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("ok") { return .deleteExperimentApiResponse(try Mixpanel.DeleteExperimentApiResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deleteExperimentApiResponse(let value): try Mixpanel.DeleteExperimentApiResponse.coder.json(value)
                case .experimentApiErrorResponse(let value): try Mixpanel.ExperimentApiErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
