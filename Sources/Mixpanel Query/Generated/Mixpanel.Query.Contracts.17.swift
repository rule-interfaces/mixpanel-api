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

extension MixpanelQueryContracts.API.Events.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: MixpanelQueryContracts.API.Events.Properties.Top.Request.GetQuery
            ) async throws(Mixpanel.Query.Failure) -> [String: MixpanelQueryContracts.API.Events.Properties.Top.Reply.Get]
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Top: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Properties.Top.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events/properties/top"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Properties.Top.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Top {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Properties.Top.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var workspaceId: Int64?
        public var limit: Int64?

        public init(projectId: Int64, event: String, workspaceId: Int64? = nil, limit: Int64? = nil) {
            self.projectId = projectId
            self.event = event
            self.workspaceId = workspaceId
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Top {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Events.Properties.Top.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}
