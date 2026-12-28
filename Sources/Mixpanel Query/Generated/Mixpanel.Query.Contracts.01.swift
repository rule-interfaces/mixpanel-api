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
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Insights.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Insights.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Insights: HTTP.Interface {}

extension MixpanelQueryContracts.API.Insights.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/insights"
        HTTP.Query.form(MixpanelQueryContracts.API.Insights.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Insights {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Insights.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var bookmarkId: Int64
        public var workspaceId: Int64?

        public init(projectId: Int64, bookmarkId: Int64, workspaceId: Int64? = nil) {
            self.projectId = projectId
            self.bookmarkId = bookmarkId
            self.workspaceId = workspaceId
        }
    }
}

extension MixpanelQueryContracts.API.Insights {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Insights.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var computedAt: String?
        public var dateRange: MixpanelQueryContracts.API.Insights.Reply.Get.DateRange?
        public var headers: [String]?
        public var series: JSON?

        public init(computedAt: String? = nil, dateRange: MixpanelQueryContracts.API.Insights.Reply.Get.DateRange? = nil, headers: [String]? = nil, series: JSON? = nil) {
            self.computedAt = computedAt
            self.dateRange = dateRange
            self.headers = headers
            self.series = series
        }
    }
}

extension MixpanelQueryContracts.API.Insights.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        public var fromDate: String?
        public var toDate: String?

        public init(fromDate: String? = nil, toDate: String? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
