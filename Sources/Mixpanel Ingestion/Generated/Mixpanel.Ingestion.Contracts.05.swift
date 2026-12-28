public import Byte
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mixpanel_Ingestion_Types

extension MixpanelIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LookupTables: LookupTables.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MixpanelIngestionContracts.API.LookupTables.Request.ListQuery) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.LookupTables.Reply.List
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: MixpanelIngestionContracts.API.LookupTables.Request.ReplaceQuery,
                _ request: [Byte]
            ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.LookupTables.Reply.Replace
        }
    }
}

extension MixpanelIngestionContracts.API.LookupTables: HTTP.Interface {}

extension MixpanelIngestionContracts.API.LookupTables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lookup-tables"
        HTTP.Query.form(MixpanelIngestionContracts.API.LookupTables.Request.ListQuery.self)
    }
}

extension MixpanelIngestionContracts.API.LookupTables.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "lookup-tables"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(MixpanelIngestionContracts.API.LookupTables.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "text", subtype: "csv"))
    }
}

extension MixpanelIngestionContracts.API.LookupTables {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.LookupTables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension MixpanelIngestionContracts.API.LookupTables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension MixpanelIngestionContracts.API.LookupTables {
    public enum Reply {}
}

extension MixpanelIngestionContracts.API.LookupTables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Double?
        public var status: String?
        public var results: [MixpanelIngestionContracts.API.LookupTables.Reply.List.Results]?

        public init(code: Double? = nil, status: String? = nil, results: [MixpanelIngestionContracts.API.LookupTables.Reply.List.Results]? = nil) {
            self.code = code
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelIngestionContracts.API.LookupTables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var status: String?

        public init(code: Int64? = nil, status: String? = nil) {
            self.code = code
            self.status = status
        }
    }
}

extension MixpanelIngestionContracts.API.LookupTables.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
