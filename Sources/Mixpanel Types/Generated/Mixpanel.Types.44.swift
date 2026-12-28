public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagApiResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var tags: [String]
        public var context: String
        public var servingMethod: Mixpanel.FeatureFlagApiResponse.ServingMethod
        public var ruleset: Mixpanel.ManagementRuleSet
        public var id: String
        public var projectId: Int64
        public let contentType: Mixpanel.FeatureFlagApiResponse.ContentType
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canUpdateBasic: Bool?
        public var isSuperadmin: Bool?
        public var allowStaffOverride: Bool?
        public var canView: Bool?
        public var canShare: Bool?
        public var canPin: Bool?
        public var isSharedWithProject: Bool?
        public var description: String?
        public var experimentId: String?
        public var status: Mixpanel.FeatureFlagApiResponse.Status?
        public var dataGroupId: Mixpanel.FeatureFlagApiResponse.DataGroupId?
        public var workspaceId: Int64?
        public var isExperimentActive: Bool?
        public var hashSalt: String?
        public var resetHashSalt: Bool?
        public var creatorId: Int64?
        public var creatorName: String?
        public var creatorEmail: String?
        public var lastModifiedById: Int64?
        public var lastModifiedByName: String?
        public var lastModifiedByEmail: String?
        public var isFavorited: Bool?
        public var pinnedDate: String?
        public var enabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentEnvironmentsId: String?
        public var projectName: String?

        public init(
            name: String,
            key: String,
            tags: [String],
            context: String,
            servingMethod: Mixpanel.FeatureFlagApiResponse.ServingMethod,
            ruleset: Mixpanel.ManagementRuleSet,
            id: String,
            projectId: Int64,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canUpdateBasic: Bool? = nil,
            isSuperadmin: Bool? = nil,
            allowStaffOverride: Bool? = nil,
            canView: Bool? = nil,
            canShare: Bool? = nil,
            canPin: Bool? = nil,
            isSharedWithProject: Bool? = nil,
            description: String? = nil,
            experimentId: String? = nil,
            status: Mixpanel.FeatureFlagApiResponse.Status? = nil,
            dataGroupId: Mixpanel.FeatureFlagApiResponse.DataGroupId? = nil,
            workspaceId: Int64? = nil,
            isExperimentActive: Bool? = nil,
            hashSalt: String? = nil,
            resetHashSalt: Bool? = nil,
            creatorId: Int64? = nil,
            creatorName: String? = nil,
            creatorEmail: String? = nil,
            lastModifiedById: Int64? = nil,
            lastModifiedByName: String? = nil,
            lastModifiedByEmail: String? = nil,
            isFavorited: Bool? = nil,
            pinnedDate: String? = nil,
            enabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentEnvironmentsId: String? = nil,
            projectName: String? = nil
        ) {
            self.name = name
            self.key = key
            self.tags = tags
            self.context = context
            self.servingMethod = servingMethod
            self.ruleset = ruleset
            self.id = id
            self.projectId = projectId
            self.created = created
            self.modified = modified
            self.canUpdateBasic = canUpdateBasic
            self.isSuperadmin = isSuperadmin
            self.allowStaffOverride = allowStaffOverride
            self.canView = canView
            self.canShare = canShare
            self.canPin = canPin
            self.isSharedWithProject = isSharedWithProject
            self.description = description
            self.experimentId = experimentId
            self.status = status
            self.dataGroupId = dataGroupId
            self.workspaceId = workspaceId
            self.isExperimentActive = isExperimentActive
            self.hashSalt = hashSalt
            self.resetHashSalt = resetHashSalt
            self.creatorId = creatorId
            self.creatorName = creatorName
            self.creatorEmail = creatorEmail
            self.lastModifiedById = lastModifiedById
            self.lastModifiedByName = lastModifiedByName
            self.lastModifiedByEmail = lastModifiedByEmail
            self.isFavorited = isFavorited
            self.pinnedDate = pinnedDate
            self.enabledAt = enabledAt
            self.deleted = deleted
            self.contentEnvironmentsId = contentEnvironmentsId
            self.projectName = projectName
            self.contentType = .featureFlags
        }

        private init(
            name: String,
            key: String,
            tags: [String],
            context: String,
            servingMethod: Mixpanel.FeatureFlagApiResponse.ServingMethod,
            ruleset: Mixpanel.ManagementRuleSet,
            id: String,
            projectId: Int64,
            contentType: Mixpanel.FeatureFlagApiResponse.ContentType,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canUpdateBasic: Bool?,
            isSuperadmin: Bool?,
            allowStaffOverride: Bool?,
            canView: Bool?,
            canShare: Bool?,
            canPin: Bool?,
            isSharedWithProject: Bool?,
            description: String?,
            experimentId: String?,
            status: Mixpanel.FeatureFlagApiResponse.Status?,
            dataGroupId: Mixpanel.FeatureFlagApiResponse.DataGroupId?,
            workspaceId: Int64?,
            isExperimentActive: Bool?,
            hashSalt: String?,
            resetHashSalt: Bool?,
            creatorId: Int64?,
            creatorName: String?,
            creatorEmail: String?,
            lastModifiedById: Int64?,
            lastModifiedByName: String?,
            lastModifiedByEmail: String?,
            isFavorited: Bool?,
            pinnedDate: String?,
            enabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            contentEnvironmentsId: String?,
            projectName: String?
        ) {
            self.name = name
            self.key = key
            self.tags = tags
            self.context = context
            self.servingMethod = servingMethod
            self.ruleset = ruleset
            self.id = id
            self.projectId = projectId
            self.contentType = contentType
            self.created = created
            self.modified = modified
            self.canUpdateBasic = canUpdateBasic
            self.isSuperadmin = isSuperadmin
            self.allowStaffOverride = allowStaffOverride
            self.canView = canView
            self.canShare = canShare
            self.canPin = canPin
            self.isSharedWithProject = isSharedWithProject
            self.description = description
            self.experimentId = experimentId
            self.status = status
            self.dataGroupId = dataGroupId
            self.workspaceId = workspaceId
            self.isExperimentActive = isExperimentActive
            self.hashSalt = hashSalt
            self.resetHashSalt = resetHashSalt
            self.creatorId = creatorId
            self.creatorName = creatorName
            self.creatorEmail = creatorEmail
            self.lastModifiedById = lastModifiedById
            self.lastModifiedByName = lastModifiedByName
            self.lastModifiedByEmail = lastModifiedByEmail
            self.isFavorited = isFavorited
            self.pinnedDate = pinnedDate
            self.enabledAt = enabledAt
            self.deleted = deleted
            self.contentEnvironmentsId = contentEnvironmentsId
            self.projectName = projectName
        }
    }
}

extension Mixpanel.FeatureFlagApiResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Mixpanel.FeatureFlagApiResponse.DataGroupId {
    public static var coder: Mixpanel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Mixpanel.FeatureFlagApiResponse.ServingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            case "remote_or_local": .remoteOrLocal
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .remoteOrLocal: "remote_or_local"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension Mixpanel.FeatureFlagApiResponse.ContentType {
    public var description: String { rawValue }
}

extension Mixpanel.FeatureFlagApiResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case archived
        case other(String)
    }
}

extension Mixpanel.FeatureFlagApiResponse {
    public enum DataGroupId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Mixpanel.FeatureFlagApiResponse {
    public enum ServingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case remoteOrLocal
        case remoteOnly
        case other(String)
    }
}

extension Mixpanel.FeatureFlagApiResponse {
    public enum ContentType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlags = "feature-flags"
    }
}
