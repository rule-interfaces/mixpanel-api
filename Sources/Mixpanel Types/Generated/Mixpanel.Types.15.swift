public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServiceAccountsForProjectResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Mixpanel.ListServiceAccountsForProjectResponse.Results]?
        public var status: String?

        public init(results: [Mixpanel.ListServiceAccountsForProjectResponse.Results]? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}

extension Mixpanel.ListServiceAccountsForProjectResponse.Results.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "admin": .admin
            case "analyst": .analyst
            case "consumer": .consumer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .admin: "admin"
        case .analyst: "analyst"
        case .consumer: "consumer"
        case .other(let value): value
        }
    }
}

extension Mixpanel.ListServiceAccountsForProjectResponse.Results.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "team": .team
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .team: "team"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Mixpanel.ListServiceAccountsForProjectResponse.Results {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case analyst
        case consumer
        case other(String)
    }
}

extension Mixpanel.ListServiceAccountsForProjectResponse.Results {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case team
        case organization
        case other(String)
    }
}

extension Mixpanel.ListServiceAccountsForProjectResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var username: String?
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Int64?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var user: Int64?
        @Named("hasSensitiveAccess")
        public var hasSensitiveAccess: Bool?
        public var role: Mixpanel.ListServiceAccountsForProjectResponse.Results.Role?
        public var roleOrder: Int64?
        public var targetType: Mixpanel.ListServiceAccountsForProjectResponse.Results.TargetType?
        public var email: String?

        public init(
            id: Int64? = nil,
            username: String? = nil,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Int64? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            user: Int64? = nil,
            hasSensitiveAccess: Bool? = nil,
            role: Mixpanel.ListServiceAccountsForProjectResponse.Results.Role? = nil,
            roleOrder: Int64? = nil,
            targetType: Mixpanel.ListServiceAccountsForProjectResponse.Results.TargetType? = nil,
            email: String? = nil
        ) {
            self.id = id
            self.username = username
            self.lastUsed = lastUsed
            self.expires = expires
            self.creator = creator
            self.created = created
            self.user = user
            self.hasSensitiveAccess = hasSensitiveAccess
            self.role = role
            self.roleOrder = roleOrder
            self.targetType = targetType
            self.email = email
        }
    }
}
