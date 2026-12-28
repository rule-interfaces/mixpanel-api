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

extension MixpanelQueryContracts.API.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Stream.Query.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Stream.Query.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Stream.Query: HTTP.Interface {}

extension MixpanelQueryContracts.API.Stream.Query.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/stream/query"
        HTTP.Query.form(MixpanelQueryContracts.API.Stream.Query.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Stream.Query {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Stream.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var distinctIds: String
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?

        public init(projectId: Int64, distinctIds: String, fromDate: String, toDate: String, workspaceId: Int64? = nil) {
            self.projectId = projectId
            self.distinctIds = distinctIds
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
        }
    }
}

extension MixpanelQueryContracts.API.Stream.Query {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Stream.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results?

        public init(status: String? = nil, results: MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var event: String?
        public var properties: JSON?

        public init(event: String? = nil, properties: JSON? = nil) {
            self.event = event
            self.properties = properties
        }
    }
}

extension MixpanelQueryContracts.API.Stream.Query.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var events: [MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results.Events]?

        public init(events: [MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results.Events]? = nil) {
            self.events = events
        }
    }
}
