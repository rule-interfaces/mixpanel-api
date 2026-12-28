import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Query_Types

extension MixpanelQueryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Engage: Engage.Interface, Sendable {
        public protocol Interface {
            func query(
                _ query: MixpanelQueryContracts.API.Engage.Request.Query2,
                _ request: MixpanelQueryContracts.API.Engage.Request.Query
            ) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Engage.Reply.Query
        }
    }
}

extension MixpanelQueryContracts.API.Engage: HTTP.Interface {}

extension MixpanelQueryContracts.API.Engage.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/query/engage"
        HTTP.Query.form(MixpanelQueryContracts.API.Engage.Request.Query2.self)
        HTTP.Body.form(MixpanelQueryContracts.API.Engage.Request.Query.self)
    }
}

extension MixpanelQueryContracts.API.Engage {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var workspaceId: Int64?

        public init(projectId: Int64, workspaceId: Int64? = nil) {
            self.projectId = projectId
            self.workspaceId = workspaceId
        }
    }
}

extension MixpanelQueryContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query: Hashable, Sendable, Form.Coded {
        public var distinctId: String?
        public var distinctIds: String?
        public var dataGroupId: String?
        public var `where`: String?
        public var outputProperties: [String]?
        public var sessionId: String?
        public var page: Int64?
        public var behaviors: Int64?
        public var asOfTimestamp: Int64?
        public var filterByCohort: String?
        public var includeAllUsers: Bool?

        public init(
            distinctId: String? = nil,
            distinctIds: String? = nil,
            dataGroupId: String? = nil,
            where: String? = nil,
            outputProperties: [String]? = nil,
            sessionId: String? = nil,
            page: Int64? = nil,
            behaviors: Int64? = nil,
            asOfTimestamp: Int64? = nil,
            filterByCohort: String? = nil,
            includeAllUsers: Bool? = nil
        ) {
            self.distinctId = distinctId
            self.distinctIds = distinctIds
            self.dataGroupId = dataGroupId
            self.`where` = `where`
            self.outputProperties = outputProperties
            self.sessionId = sessionId
            self.page = page
            self.behaviors = behaviors
            self.asOfTimestamp = asOfTimestamp
            self.filterByCohort = filterByCohort
            self.includeAllUsers = includeAllUsers
        }
    }
}

extension MixpanelQueryContracts.API.Engage {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Engage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        public var pageSize: Int64?
        public var sessionId: String?
        public var status: String?
        public var total: Int64?
        public var results: [MixpanelQueryContracts.API.Engage.Reply.Query.Results]?

        public init(
            page: Int64? = nil,
            pageSize: Int64? = nil,
            sessionId: String? = nil,
            status: String? = nil,
            total: Int64? = nil,
            results: [MixpanelQueryContracts.API.Engage.Reply.Query.Results]? = nil
        ) {
            self.page = page
            self.pageSize = pageSize
            self.sessionId = sessionId
            self.status = status
            self.total = total
            self.results = results
        }
    }
}

extension MixpanelQueryContracts.API.Engage.Reply.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        @Named("$distinct_id")
        public var distinctId: Int64?
        @Named("$properties")
        public var properties: JSON?

        public init(distinctId: Int64? = nil, properties: JSON? = nil) {
            self.distinctId = distinctId
            self.properties = properties
        }
    }
}
