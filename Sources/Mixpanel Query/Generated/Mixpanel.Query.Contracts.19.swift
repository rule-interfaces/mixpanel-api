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
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var top: MixpanelQueryContracts.API.Events.Properties.Top { get }
            var values: MixpanelQueryContracts.API.Events.Properties.Values { get }
            func get(_ query: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Events.Properties.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties: HTTP.Interface {}

extension MixpanelQueryContracts.API.Events.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/events/properties"
        HTTP.Query.form(MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Events.Properties {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Events.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var event: String
        public var name: String
        public var type: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.TypeValue
        public var unit: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Unit
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?
        public var values: [String]?
        public var interval: Int64?
        public var format: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Format?
        public var limit: Int64?

        public init(
            projectId: Int64,
            event: String,
            name: String,
            type: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.TypeValue,
            unit: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Unit,
            fromDate: String,
            toDate: String,
            workspaceId: Int64? = nil,
            values: [String]? = nil,
            interval: Int64? = nil,
            format: MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Format? = nil,
            limit: Int64? = nil
        ) {
            self.projectId = projectId
            self.event = event
            self.name = name
            self.type = type
            self.unit = unit
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
            self.values = values
            self.interval = interval
            self.format = format
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Events.Properties.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: MixpanelQueryContracts.API.Events.Properties.Reply.Get.Data?
        public var legendSize: Int64?

        public init(data: MixpanelQueryContracts.API.Events.Properties.Reply.Get.Data? = nil, legendSize: Int64? = nil) {
            self.data = data
            self.legendSize = legendSize
        }
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case general
        case unique
        case average
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case month
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case csv
    }
}

extension MixpanelQueryContracts.API.Events.Properties.Reply.Get {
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
