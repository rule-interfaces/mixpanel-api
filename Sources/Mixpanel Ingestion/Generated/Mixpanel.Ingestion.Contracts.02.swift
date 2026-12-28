import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Ingestion_Types

extension MixpanelIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Track: Track.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MixpanelIngestionContracts.API.Track.Request.CreateQuery,
                _ request: [MixpanelIngestionContracts.API.Track.Request.CreateBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func createIdentity(_ request: MixpanelIngestionContracts.API.Track.Request.CreateIdentity) async throws(Mixpanel.Ingestion.Failure) -> String
            func createAlias(_ request: MixpanelIngestionContracts.API.Track.Request.CreateAlias) async throws(Mixpanel.Ingestion.Failure) -> String
        }
    }
}

extension MixpanelIngestionContracts.API.Track: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Track.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "track"
        HTTP.Query.form(MixpanelIngestionContracts.API.Track.Request.CreateQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Track.Request.CreateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Track.CreateIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "track"
        HTTP.Body.form(MixpanelIngestionContracts.API.Track.Request.CreateIdentity.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Track.CreateAlias: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "track"
        HTTP.Body.form(MixpanelIngestionContracts.API.Track.Request.CreateAlias.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Track {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Track.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var verbose: Int64?
        public var img: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, verbose: Int64? = nil, img: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.verbose = verbose
            self.img = img
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Track.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var properties: MixpanelIngestionContracts.API.Track.Request.CreateBody.Properties

        public init(event: String, properties: MixpanelIngestionContracts.API.Track.Request.CreateBody.Properties) {
            self.event = event
            self.properties = properties
        }
    }
}

extension MixpanelIngestionContracts.API.Track.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateIdentity: Hashable, Sendable, Form.Coded {
        public var data: String
        public var strict: Int64?

        public init(data: String, strict: Int64? = nil) {
            self.data = data
            self.strict = strict
        }
    }
}

extension MixpanelIngestionContracts.API.Track.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateAlias: Hashable, Sendable, Form.Coded {
        public var data: String
        public var strict: Int64?

        public init(data: String, strict: Int64? = nil) {
            self.data = data
            self.strict = strict
        }
    }
}

extension MixpanelIngestionContracts.API.Track.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var time: Int64?
        public var distinctId: String?
        @Named("$insert_id")
        public var insertId: String?
        @Rest
        public var additional: [String: JSON]

        public init(token: String? = nil, time: Int64? = nil, distinctId: String? = nil, insertId: String? = nil, additional: [String: JSON] = [:]) {
            self.token = token
            self.time = time
            self.distinctId = distinctId
            self.insertId = insertId
            self.additional = additional
        }
    }
}
