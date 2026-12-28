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
    public struct Funnels: Funnels.Interface, Sendable {
        public protocol Interface {
            var list: MixpanelQueryContracts.API.Funnels.List { get }
            func get(_ query: MixpanelQueryContracts.API.Funnels.Request.GetQuery) async throws(Mixpanel.Query.Failure) -> MixpanelQueryContracts.API.Funnels.Reply.Get
        }
    }
}

extension MixpanelQueryContracts.API.Funnels: HTTP.Interface {}

extension MixpanelQueryContracts.API.Funnels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/query/funnels"
        HTTP.Query.form(MixpanelQueryContracts.API.Funnels.Request.GetQuery.self)
    }
}

extension MixpanelQueryContracts.API.Funnels {
    public enum Request {}
}

extension MixpanelQueryContracts.API.Funnels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var funnelId: Int64
        public var fromDate: String
        public var toDate: String
        public var workspaceId: Int64?
        public var length: Int64?
        public var lengthUnit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.LengthUnit?
        public var interval: Int64?
        public var unit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.Unit?
        public var on: String?
        public var `where`: String?
        public var limit: Int64?

        public init(
            projectId: Int64,
            funnelId: Int64,
            fromDate: String,
            toDate: String,
            workspaceId: Int64? = nil,
            length: Int64? = nil,
            lengthUnit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.LengthUnit? = nil,
            interval: Int64? = nil,
            unit: MixpanelQueryContracts.API.Funnels.Request.GetQuery.Unit? = nil,
            on: String? = nil,
            where: String? = nil,
            limit: Int64? = nil
        ) {
            self.projectId = projectId
            self.funnelId = funnelId
            self.fromDate = fromDate
            self.toDate = toDate
            self.workspaceId = workspaceId
            self.length = length
            self.lengthUnit = lengthUnit
            self.interval = interval
            self.unit = unit
            self.on = on
            self.`where` = `where`
            self.limit = limit
        }
    }
}

extension MixpanelQueryContracts.API.Funnels {
    public enum Reply {}
}

extension MixpanelQueryContracts.API.Funnels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var meta: MixpanelQueryContracts.API.Funnels.Reply.Get.Meta?
        public var data: [String: MixpanelQueryContracts.API.Funnels.Reply.Get.Data]?

        public init(meta: MixpanelQueryContracts.API.Funnels.Reply.Get.Meta? = nil, data: [String: MixpanelQueryContracts.API.Funnels.Reply.Get.Data]? = nil) {
            self.meta = meta
            self.data = data
        }
    }
}

extension MixpanelQueryContracts.API.Funnels.Request.GetQuery.LengthUnit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Funnels.Request.GetQuery.Unit {
    public var description: String { rawValue }
}

extension MixpanelQueryContracts.API.Funnels.Request.GetQuery {
    public enum LengthUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case hour
        case minute
        case second
    }
}

extension MixpanelQueryContracts.API.Funnels.Request.GetQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension MixpanelQueryContracts.API.Funnels.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var goal: String?
        public var stepConvRatio: Double?
        public var overallConvRatio: Double?
        public var avgTime: Int64?
        public var avgTimeFromStart: Int64?
        public var event: String?
        public var stepLabel: String?
        public var customEvent: Bool?
        public var customEventId: Int64?

        public init(
            count: Int64? = nil,
            goal: String? = nil,
            stepConvRatio: Double? = nil,
            overallConvRatio: Double? = nil,
            avgTime: Int64? = nil,
            avgTimeFromStart: Int64? = nil,
            event: String? = nil,
            stepLabel: String? = nil,
            customEvent: Bool? = nil,
            customEventId: Int64? = nil
        ) {
            self.count = count
            self.goal = goal
            self.stepConvRatio = stepConvRatio
            self.overallConvRatio = overallConvRatio
            self.avgTime = avgTime
            self.avgTimeFromStart = avgTimeFromStart
            self.event = event
            self.stepLabel = stepLabel
            self.customEvent = customEvent
            self.customEventId = customEventId
        }
    }
}

extension MixpanelQueryContracts.API.Funnels.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analysis: Hashable, Sendable, JSON.Coded {
        public var completion: Int64?
        public var startingAmount: Int64?
        public var steps: Int64?
        public var worst: Int64?

        public init(completion: Int64? = nil, startingAmount: Int64? = nil, steps: Int64? = nil, worst: Int64? = nil) {
            self.completion = completion
            self.startingAmount = startingAmount
            self.steps = steps
            self.worst = worst
        }
    }
}

extension MixpanelQueryContracts.API.Funnels.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var dates: [String]?

        public init(dates: [String]? = nil) {
            self.dates = dates
        }
    }
}

extension MixpanelQueryContracts.API.Funnels.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var steps: [MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Steps]?
        public var analysis: MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Analysis?

        public init(steps: [MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Steps]? = nil, analysis: MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Analysis? = nil) {
            self.steps = steps
            self.analysis = analysis
        }
    }
}
