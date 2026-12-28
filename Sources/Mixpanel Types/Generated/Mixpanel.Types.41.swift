public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletionJobResult: Hashable, Sendable, JSON.Coded {
        public var trackingId: String
        public var status: Mixpanel.DeletionJobResult.Status
        public var requestingUser: String
        public var complianceType: String
        public var projectId: Double
        public var dateRequested: String
        public var distinctIds: [String]

        public init(trackingId: String, status: Mixpanel.DeletionJobResult.Status, requestingUser: String, complianceType: String, projectId: Double, dateRequested: String, distinctIds: [String]) {
            self.trackingId = trackingId
            self.status = status
            self.requestingUser = requestingUser
            self.complianceType = complianceType
            self.projectId = projectId
            self.dateRequested = dateRequested
            self.distinctIds = distinctIds
        }
    }
}

extension Mixpanel.DeletionJobResult.Status {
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

extension Mixpanel.DeletionJobResult {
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
