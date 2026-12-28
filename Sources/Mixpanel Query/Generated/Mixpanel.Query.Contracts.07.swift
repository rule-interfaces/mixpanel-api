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

extension MixpanelQueryContracts.API.Segmentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sum: Sum.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Sum.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Sum: HTTP.Interface {}

extension MixpanelQueryContracts.API.Segmentation.Sum.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/segmentation/sum"
        HTTP.Query.form(MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Segmentation.Sum {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Segmentation.Sum.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var fromDate: String
        public var toDate: String
        public var on: String
        public var workspaceId: Int64?
        public var unit: MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.Unit?
        public var `where`: String?

        public init(
            projectId: Int64,
            event: String,
            fromDate: String,
            toDate: String,
            on: String,
            workspaceId: Int64? = nil,
            unit: MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.Unit? = nil,
            where: String? = nil
        ) {
            self.projectId = projectId
            self.event = event
            self.fromDate = fromDate
            self.toDate = toDate
            self.on = on
            self.workspaceId = workspaceId
            self.unit = unit
            self.`where` = `where`
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Sum {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Segmentation.Sum.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var computedAt: String?
        public var results: [String: Int64]?

        public init(status: String? = nil, computedAt: String? = nil, results: [String: Int64]? = nil) {
            self.status = status
            self.computedAt = computedAt
            self.results = results
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
    }
}
