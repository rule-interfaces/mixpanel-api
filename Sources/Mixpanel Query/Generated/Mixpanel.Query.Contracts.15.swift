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

extension MixpanelQueryContracts.API.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Events.Top.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Top.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Events.Top: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Top.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events/top"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Top.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events.Top {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Top.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var type: MixpanelQueryContracts.API.Events.Top.Request.GetQuery.TypeValue
        public var workspaceId: Int64?
        public var limit: Int64?

        public init(projectId: Int64, type: MixpanelQueryContracts.API.Events.Top.Request.GetQuery.TypeValue, workspaceId: Int64? = nil, limit: Int64? = nil) {
            self.projectId = projectId
            self.type = type
            self.workspaceId = workspaceId
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Events.Top {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Events.Top.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var events: [MixpanelQueryContracts.API.Events.Top.Reply.Get.Events]?
        public var type: String?

        public init(events: [MixpanelQueryContracts.API.Events.Top.Reply.Get.Events]? = nil, type: String? = nil) {
            self.events = events
            self.type = type
        }
    }
}

extension MixpanelQueryContracts.API.Events.Top.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Top.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}

extension MixpanelQueryContracts.API.Events.Top.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var event: String?
        public var percentChange: Double?

        public init(amount: Int64? = nil, event: String? = nil, percentChange: Double? = nil) {
            self.amount = amount
            self.event = event
            self.percentChange = percentChange
        }
    }
}
