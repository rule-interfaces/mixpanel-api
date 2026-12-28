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
    public struct Retention: Retention.Interface, Sendable {
        public protocol Interface {
            var addiction: MixpanelQueryContracts.API.Retention.Addiction { get }
            func get(_ query: MixpanelQueryContracts.API.Retention.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> [String: MixpanelQueryContracts.API.Retention.Reply.Get]
        }
    }
}

extension MixpanelQueryContracts.API.Retention: HTTP.Interface {}

extension MixpanelQueryContracts.API.Retention.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/retention"
        HTTP.Query.form(MixpanelQueryContracts.API.Retention.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Retention {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Retention.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?
        public var retentionType: MixpanelQueryContracts.API.Retention.Request.GetQuery.RetentionType?
        public var bornEvent: String?
        public var event: String?
        public var bornWhere: String?
        public var `where`: String?
        public var interval: Int64?
        public var intervalCount: Int64?
        public var unit: MixpanelQueryContracts.API.Retention.Request.GetQuery.Unit?
        public var unboundedRetention: Bool?
        public var on: String?
        public var limit: Int64?

        public init(
            projectId: Int64,
            fromDate: String,
            toDate: String,
            workspaceId: Int64? = nil,
            retentionType: MixpanelQueryContracts.API.Retention.Request.GetQuery.RetentionType? = nil,
            bornEvent: String? = nil,
            event: String? = nil,
            bornWhere: String? = nil,
            where: String? = nil,
            interval: Int64? = nil,
            intervalCount: Int64? = nil,
            unit: MixpanelQueryContracts.API.Retention.Request.GetQuery.Unit? = nil,
            unboundedRetention: Bool? = nil,
            on: String? = nil,
            limit: Int64? = nil
        ) {
            self.projectId = projectId
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
            self.retentionType = retentionType
            self.bornEvent = bornEvent
            self.event = event
            self.bornWhere = bornWhere
            self.`where` = `where`
            self.interval = interval
            self.intervalCount = intervalCount
            self.unit = unit
            self.unboundedRetention = unboundedRetention
            self.on = on
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Retention {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Retention.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var counts: [Int64]?
        public var first: Int64?

        public init(counts: [Int64]? = nil, first: Int64? = nil) {
            self.counts = counts
            self.first = first
        }
    }
}

extension MixpanelQueryContracts.API.Retention.Request.GetQuery.RetentionType {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Retention.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Retention.Request.GetQuery {
    public enum RetentionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case birth
        case compounded
    }
}

extension MixpanelQueryContracts.API.Retention.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}
