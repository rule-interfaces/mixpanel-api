import Coder_Macros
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
public import Mixpanel_Ingestion_Types

extension MixpanelIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MixpanelIngestionContracts.API.Import.Request.CreateQuery,
                _ request: [MixpanelIngestionContracts.API.Import.Request.CreateBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.Import.Reply.Create
            func merge(
                _ query: MixpanelIngestionContracts.API.Import.Request.MergeQuery,
                _ request: [MixpanelIngestionContracts.API.Import.Request.MergeBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> MixpanelIngestionContracts.API.Import.Reply.Merge
        }
    }
}

extension MixpanelIngestionContracts.API.Import: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "import"
        HTTP.Query.form(MixpanelIngestionContracts.API.Import.Request.CreateQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Import.Request.CreateBody].self)
    }
}

extension MixpanelIngestionContracts.API.Import.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "import"
        HTTP.Query.form(MixpanelIngestionContracts.API.Import.Request.MergeQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Import.Request.MergeBody].self)
    }
}

extension MixpanelIngestionContracts.API.Import {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Import.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var strict: MixpanelIngestionContracts.API.Import.Request.CreateQuery.Strict
        public var projectId: String

        public init(strict: MixpanelIngestionContracts.API.Import.Request.CreateQuery.Strict, projectId: String) {
            self.strict = strict
            self.projectId = projectId
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var properties: MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties

        public init(event: String, properties: MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties) {
            self.event = event
            self.properties = properties
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MergeQuery: Hashable, Sendable, Form.Coded {
        public var strict: MixpanelIngestionContracts.API.Import.Request.MergeQuery.Strict
        public var projectId: String?

        public init(strict: MixpanelIngestionContracts.API.Import.Request.MergeQuery.Strict, projectId: String? = nil) {
            self.strict = strict
            self.projectId = projectId
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeBody: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var properties: MixpanelIngestionContracts.API.Import.Request.MergeBody.Properties

        public init(event: String, properties: MixpanelIngestionContracts.API.Import.Request.MergeBody.Properties) {
            self.event = event
            self.properties = properties
        }
    }
}

extension MixpanelIngestionContracts.API.Import {
    public enum Reply {}
}

extension MixpanelIngestionContracts.API.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var numRecordsImported: Int64?
        public var status: String?

        public init(code: Int64? = nil, numRecordsImported: Int64? = nil, status: String? = nil) {
            self.code = code
            self.numRecordsImported = numRecordsImported
            self.status = status
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var numRecordsImported: Int64?
        public var status: String?

        public init(code: Int64? = nil, numRecordsImported: Int64? = nil, status: String? = nil) {
            self.code = code
            self.numRecordsImported = numRecordsImported
            self.status = status
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Request.CreateQuery.Strict {
    public var description: String { rawValue }
}

extension MixpanelIngestionContracts.API.Import.Request.CreateQuery {
    public enum Strict: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties.Time {
    public static var coder: Mixpanel.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties {
    public enum Time: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension MixpanelIngestionContracts.API.Import.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var time: MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties.Time
        public var distinctId: String
        @Named("$insert_id")
        public var insertId: String
        @Rest
        public var additional: [String: JSON]

        public init(time: MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties.Time, distinctId: String, insertId: String, additional: [String: JSON] = [:]) {
            self.time = time
            self.distinctId = distinctId
            self.insertId = insertId
            self.additional = additional
        }
    }
}

extension MixpanelIngestionContracts.API.Import.Request.MergeQuery.Strict {
    public var description: String { rawValue }
}

extension MixpanelIngestionContracts.API.Import.Request.MergeQuery {
    public enum Strict: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _0 = "0"
        case _1 = "1"
    }
}

extension MixpanelIngestionContracts.API.Import.Request.MergeBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("$distinct_ids")
        public var distinctIds: [String]
        public var token: String

        public init(distinctIds: [String], token: String) {
            self.distinctIds = distinctIds
            self.token = token
        }
    }
}
