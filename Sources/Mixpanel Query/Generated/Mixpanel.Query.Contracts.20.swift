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
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var top: MixpanelQueryContracts.API.Events.Top { get }
            var names: MixpanelQueryContracts.API.Events.Names { get }
            var properties: MixpanelQueryContracts.API.Events.Properties { get }
            func get(_ query: MixpanelQueryContracts.API.Events.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Events: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var type: MixpanelQueryContracts.API.Events.Request.GetQuery.TypeValue
        public var unit: MixpanelQueryContracts.API.Events.Request.GetQuery.Unit
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?
        public var interval: Int64?
        public var format: MixpanelQueryContracts.API.Events.Request.GetQuery.Format?

        public init(
            projectId: Int64,
            event: String,
            type: MixpanelQueryContracts.API.Events.Request.GetQuery.TypeValue,
            unit: MixpanelQueryContracts.API.Events.Request.GetQuery.Unit,
            fromDate: String,
            toDate: String,
            workspaceId: Int64? = nil,
            interval: Int64? = nil,
            format: MixpanelQueryContracts.API.Events.Request.GetQuery.Format? = nil
        ) {
            self.projectId = projectId
            self.event = event
            self.type = type
            self.unit = unit
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
            self.interval = interval
            self.format = format
        }
    }
}

extension MixpanelQueryContracts.API.Events {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: MixpanelQueryContracts.API.Events.Reply.Get.Data?
        public var legendSize: Int64?

        public init(data: MixpanelQueryContracts.API.Events.Reply.Get.Data? = nil, legendSize: Int64? = nil) {
            self.data = data
            self.legendSize = legendSize
        }
    }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case month
    }
}

extension MixpanelQueryContracts.API.Events.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case csv
    }
}

extension MixpanelQueryContracts.API.Events.Reply.Get {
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
