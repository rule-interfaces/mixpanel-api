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
    public struct Segmentation: Segmentation.Interface, Sendable {
        public protocol Interface {
            var numeric: MixpanelQueryContracts.API.Segmentation.Numeric { get }
            var sum: MixpanelQueryContracts.API.Segmentation.Sum { get }
            var average: MixpanelQueryContracts.API.Segmentation.Average { get }
            func get(_ query: MixpanelQueryContracts.API.Segmentation.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation: HTTP.Interface {}

extension MixpanelQueryContracts.API.Segmentation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/segmentation"
        HTTP.Query.form(MixpanelQueryContracts.API.Segmentation.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Segmentation {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Segmentation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?
        public var on: String?
        public var unit: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.Unit?
        public var interval: Int64?
        public var `where`: String?
        public var limit: Int64?
        public var type: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.TypeValue?
        public var format: String?

        public init(
            projectId: Int64,
            event: String,
            fromDate: String,
            toDate: String,
            workspaceId: Int64? = nil,
            on: String? = nil,
            unit: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.Unit? = nil,
            interval: Int64? = nil,
            where: String? = nil,
            limit: Int64? = nil,
            type: MixpanelQueryContracts.API.Segmentation.Request.GetQuery.TypeValue? = nil,
            format: String? = nil
        ) {
            self.projectId = projectId
            self.event = event
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
            self.on = on
            self.unit = unit
            self.interval = interval
            self.`where` = `where`
            self.limit = limit
            self.type = type
            self.format = format
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Segmentation.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: MixpanelQueryContracts.API.Segmentation.Reply.Get.Data?
        public var legendSize: Int64?

        public init(data: MixpanelQueryContracts.API.Segmentation.Reply.Get.Data? = nil, legendSize: Int64? = nil) {
            self.data = data
            self.legendSize = legendSize
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Segmentation.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Segmentation.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
        case day
        case month
    }
}

extension MixpanelQueryContracts.API.Segmentation.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}

extension MixpanelQueryContracts.API.Segmentation.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var series: [String]?
        public var values: [String: JSON]?

        public init(series: [String]? = nil, values: [String: JSON]? = nil) {
            self.series = series
            self.values = values
        }
    }
}
