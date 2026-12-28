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

extension MixpanelQueryContracts.API.Funnels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Funnels.List.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> [MixpanelQueryContracts.API.Funnels.List.Reply.Get]
        }
    }
}

extension MixpanelQueryContracts.API.Funnels.List: HTTP.Interface {}

extension MixpanelQueryContracts.API.Funnels.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/funnels/list"
        HTTP.Query.form(MixpanelQueryContracts.API.Funnels.List.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Funnels.List {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Funnels.List.Request {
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

extension MixpanelQueryContracts.API.Funnels.List {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Funnels.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var funnelId: Int64?
        public var name: String?

        public init(funnelId: Int64? = nil, name: String? = nil) {
            self.funnelId = funnelId
            self.name = name
        }
    }
}
