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

extension MixpanelQueryContracts.API.Events.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MixpanelQueryContracts.API.Events.Properties.Values.Request.ListQuery) async throws(Mixpanel.Query.Failure) -> [String]
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Values: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Properties.Values.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events/properties/values"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Properties.Values.Request.ListQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Values {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Properties.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var name: String
        public var workspaceId: Int64?
        public var limit: Int64?

        public init(projectId: Int64, event: String, name: String, workspaceId: Int64? = nil, limit: Int64? = nil) {
            self.projectId = projectId
            self.event = event
            self.name = name
            self.workspaceId = workspaceId
            self.limit = limit
        }
    }
}
