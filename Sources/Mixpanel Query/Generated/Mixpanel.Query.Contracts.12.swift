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

extension MixpanelQueryContracts.API.Cohorts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Cohorts.List.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> [MixpanelQueryContracts.API.Cohorts.List.Reply.Get]
        }
    }
}

extension MixpanelQueryContracts.API.Cohorts.List: HTTP.Interface {}

extension MixpanelQueryContracts.API.Cohorts.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/query/cohorts/list"
        HTTP.Query.form(MixpanelQueryContracts.API.Cohorts.List.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Cohorts.List {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Cohorts.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var workspaceId: Int64?

        public init(projectId: Int64, workspaceId: Int64? = nil) {
            self.projectId = projectId
            self.workspaceId = workspaceId
        }
    }
}

extension MixpanelQueryContracts.API.Cohorts.List {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Cohorts.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var isVisible: Int64?
        public var description: String?
        public var created: String?
        public var projectId: Int64?
        public var id: Int64?
        public var name: String?

        public init(count: Int64? = nil, isVisible: Int64? = nil, description: String? = nil, created: String? = nil, projectId: Int64? = nil, id: Int64? = nil, name: String? = nil) {
            self.count = count
            self.isVisible = isVisible
            self.description = description
            self.created = created
            self.projectId = projectId
            self.id = id
            self.name = name
        }
    }
}
