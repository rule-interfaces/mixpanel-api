public import Async_Sequence
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: MixpanelExportContracts.API.Export.Request.GetQuery
            ) async throws(Mixpanel.Export.Failure) -> Async.Sequence.Witness<Mixpanel.Export.ExportedEvent, Mixpanel.Export.Failure>
        }
    }
}

extension MixpanelExportContracts.API.Export: HTTP.Interface {}

extension MixpanelExportContracts.API.Export.Get: HTTP.Streaming {
    public typealias Part = Mixpanel.Export.ExportedEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/export"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(MixpanelExportContracts.API.Export.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension MixpanelExportContracts.API.Export {
    public enum Request {}
}

extension MixpanelExportContracts.API.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fromDate: String
        public var toDate: String
        public var projectId: Int64?
        public var limit: Int64?
        public var event: String?
        public var `where`: String?
        public var timeInMs: Bool?

        public init(fromDate: String, toDate: String, projectId: Int64? = nil, limit: Int64? = nil, event: String? = nil, where: String? = nil, timeInMs: Bool? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
            self.projectId = projectId
            self.limit = limit
            self.event = event
            self.`where` = `where`
            self.timeInMs = timeInMs
        }
    }
}
