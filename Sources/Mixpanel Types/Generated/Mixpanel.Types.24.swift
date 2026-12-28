public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckRetrievalResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: Mixpanel.CheckRetrievalResponse.Results

        public init(status: String, results: Mixpanel.CheckRetrievalResponse.Results) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.CheckRetrievalResponse.Results.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "STAGING": .staging
            case "STARTED": .started
            case "SUCCESS": .success
            case "FAILURE": .failure
            case "REVOKED": .revoked
            case "NOT_FOUND": .notFound
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .staging: "STAGING"
        case .started: "STARTED"
        case .success: "SUCCESS"
        case .failure: "FAILURE"
        case .revoked: "REVOKED"
        case .notFound: "NOT_FOUND"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Mixpanel.CheckRetrievalResponse.Results {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case staging
        case started
        case success
        case failure
        case revoked
        case notFound
        case unknown
        case other(String)
    }
}

extension Mixpanel.CheckRetrievalResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var status: Mixpanel.CheckRetrievalResponse.Results.Status?
        public var results: String?
        public var distinctIds: [String]?

        public init(status: Mixpanel.CheckRetrievalResponse.Results.Status? = nil, results: String? = nil, distinctIds: [String]? = nil) {
            self.status = status
            self.results = results
            self.distinctIds = distinctIds
        }
    }
}
