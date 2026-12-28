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

extension MixpanelQueryContracts.API.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Names: Names.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MixpanelQueryContracts.API.Events.Names.Request.ListQuery) async throws(Mixpanel.Query.Failure) -> [String]
        }
    }
}

extension MixpanelQueryContracts.API.Events.Names: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Names.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events/names"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Names.Request.ListQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events.Names {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Names.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var type: MixpanelQueryContracts.API.Events.Names.Request.ListQuery.TypeValue
        public var workspaceId: Int64?
        public var limit: Int64?

        public init(projectId: Int64, type: MixpanelQueryContracts.API.Events.Names.Request.ListQuery.TypeValue, workspaceId: Int64? = nil, limit: Int64? = nil) {
            self.projectId = projectId
            self.type = type
            self.workspaceId = workspaceId
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Events.Names.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Names.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}
