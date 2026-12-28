public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentApiResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var contentType: String?
        public var description: String?
        public var created: String?
        public var creatorId: Int64?
        public var creatorName: String?
        public var creatorEmail: String?
        public var modified: String?
        public var deleted: String?
        public var isFavorited: Bool?
        public var pinnedDate: String?
        public var tags: [String]?
        public var lastModifiedById: Int64?
        public var lastModifiedByName: String?
        public var lastModifiedByEmail: String?
        public var canView: Bool?
        public var canUpdateBasic: Bool?
        public var canUpdateRestricted: Bool?
        public var canUpdateVisibility: Bool?
        public var isSuperadmin: Bool?
        public var allowStaffOverride: Bool?
        public var canShare: Bool?
        public var isSharedWithProject: Bool?
        public var hypothesis: String?
        public var status: Mixpanel.ExperimentApiResponse.Status?
        public var variants: [JSON]?
        public var metrics: [JSON]?
        public var settings: JSON?
        public var exposuresCache: JSON?
        public var resultsCache: JSON?
        public var startDate: String?
        public var endDate: String?
        public var featureFlag: JSON?

        public init(
            id: String? = nil,
            name: String? = nil,
            contentType: String? = nil,
            description: String? = nil,
            created: String? = nil,
            creatorId: Int64? = nil,
            creatorName: String? = nil,
            creatorEmail: String? = nil,
            modified: String? = nil,
            deleted: String? = nil,
            isFavorited: Bool? = nil,
            pinnedDate: String? = nil,
            tags: [String]? = nil,
            lastModifiedById: Int64? = nil,
            lastModifiedByName: String? = nil,
            lastModifiedByEmail: String? = nil,
            canView: Bool? = nil,
            canUpdateBasic: Bool? = nil,
            canUpdateRestricted: Bool? = nil,
            canUpdateVisibility: Bool? = nil,
            isSuperadmin: Bool? = nil,
            allowStaffOverride: Bool? = nil,
            canShare: Bool? = nil,
            isSharedWithProject: Bool? = nil,
            hypothesis: String? = nil,
            status: Mixpanel.ExperimentApiResponse.Status? = nil,
            variants: [JSON]? = nil,
            metrics: [JSON]? = nil,
            settings: JSON? = nil,
            exposuresCache: JSON? = nil,
            resultsCache: JSON? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            featureFlag: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.contentType = contentType
            self.description = description
            self.created = created
            self.creatorId = creatorId
            self.creatorName = creatorName
            self.creatorEmail = creatorEmail
            self.modified = modified
            self.deleted = deleted
            self.isFavorited = isFavorited
            self.pinnedDate = pinnedDate
            self.tags = tags
            self.lastModifiedById = lastModifiedById
            self.lastModifiedByName = lastModifiedByName
            self.lastModifiedByEmail = lastModifiedByEmail
            self.canView = canView
            self.canUpdateBasic = canUpdateBasic
            self.canUpdateRestricted = canUpdateRestricted
            self.canUpdateVisibility = canUpdateVisibility
            self.isSuperadmin = isSuperadmin
            self.allowStaffOverride = allowStaffOverride
            self.canShare = canShare
            self.isSharedWithProject = isSharedWithProject
            self.hypothesis = hypothesis
            self.status = status
            self.variants = variants
            self.metrics = metrics
            self.settings = settings
            self.exposuresCache = exposuresCache
            self.resultsCache = resultsCache
            self.startDate = startDate
            self.endDate = endDate
            self.featureFlag = featureFlag
        }
    }
}

extension Mixpanel.ExperimentApiResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "concluded": .concluded
            case "success": .success
            case "fail": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .concluded: "concluded"
        case .success: "success"
        case .fail: "fail"
        case .other(let value): value
        }
    }
}

extension Mixpanel.ExperimentApiResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case concluded
        case success
        case fail
        case other(String)
    }
}
