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

extension MixpanelQueryContracts.API.Retention {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addiction: Addiction.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Retention.Addiction.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Retention.Addiction: HTTP.Interface {}

extension MixpanelQueryContracts.API.Retention.Addiction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/retention/addiction"
        HTTP.Query.form(MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Retention.Addiction {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Retention.Addiction.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var fromDate: String
        public var toDate: String
        public var unit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.Unit
        public var addictionUnit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.AddictionUnit
        public var workspaceId: Int64?
        public var event: String?
        public var `where`: String?
        public var on: String?
        public var limit: Int64?

        public init(
            projectId: Int64,
            fromDate: String,
            toDate: String,
            unit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.Unit,
            addictionUnit: MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.AddictionUnit,
            workspaceId: Int64? = nil,
            event: String? = nil,
            where: String? = nil,
            on: String? = nil,
            limit: Int64? = nil
        ) {
            self.projectId = projectId
            self.fromDate = fromDate
            self.toDate = toDate
            self.unit = unit
            self.addictionUnit = addictionUnit
            self.workspaceId = workspaceId
            self.event = event
            self.`where` = `where`
            self.on = on
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Retention.Addiction {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Retention.Addiction.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: [String: [Int64]]?

        public init(data: [String: [Int64]]? = nil) {
            self.data = data
        }
    }
}

extension MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.AddictionUnit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery {
    public enum AddictionUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
    }
}
