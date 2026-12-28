public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mixpanel_Query_Types

extension MixpanelQueryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jql: Jql.Interface, Sendable {
        public protocol Interface {
            func query(_ query: MixpanelQueryContracts.API.Jql.Request.Query2, _ request: MixpanelQueryContracts.API.Jql.Request.Query) async throws(Mixpanel.Query.Failure) -> [JSON]
        }
    }
}

extension MixpanelQueryContracts.API.Jql: HTTP.Interface {}

extension MixpanelQueryContracts.API.Jql.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/query/jql"
        HTTP.Query.form(MixpanelQueryContracts.API.Jql.Request.Query2.self)
        HTTP.Body.form(MixpanelQueryContracts.API.Jql.Request.Query.self)
    }
}

extension MixpanelQueryContracts.API.Jql {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Jql.Request {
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

extension MixpanelQueryContracts.API.Jql.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query: Hashable, Sendable, Form.Coded {
        public var script: String
        public var params: String?

        public init(script: String, params: String? = nil) {
            self.script = script
            self.params = params
        }
    }
}
