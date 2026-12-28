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
    public struct Numeric: Numeric.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric: HTTP.Interface {}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/segmentation/numeric"
        HTTP.Query.form(MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var fromDate: String
        public var toDate: String
        public var on: String
        public var workspaceId: Int64?
        public var unit: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.Unit?
        public var `where`: String?
        public var type: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.TypeValue?

        public init(
            projectId: Int64,
            event: String,
            fromDate: String,
            toDate: String,
            on: String,
            workspaceId: Int64? = nil,
            unit: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.Unit? = nil,
            where: String? = nil,
            type: MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.TypeValue? = nil
        ) {
            self.projectId = projectId
            self.event = event
            self.fromDate = fromDate
            self.toDate = toDate
            self.on = on
            self.workspaceId = workspaceId
            self.unit = unit
            self.`where` = `where`
            self.type = type
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get.Data?
        public var legendSize: Int64?

        public init(data: MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get.Data? = nil, legendSize: Int64? = nil) {
            self.data = data
            self.legendSize = legendSize
        }
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}

extension MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var series: [String]?
        public var values: [String: [String: Int64]]?

        public init(series: [String]? = nil, values: [String: [String: Int64]]? = nil) {
            self.series = series
            self.values = values
        }
    }
}
