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
    public struct Engage: Engage.Interface, Sendable {
        public protocol Interface {
            func set(
                _ query: MixpanelIngestionContracts.API.Engage.Request.SetQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.SetBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func setOnce(
                _ query: MixpanelIngestionContracts.API.Engage.Request.SetOnceQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.SetOnceBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func add(
                _ query: MixpanelIngestionContracts.API.Engage.Request.AddQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.AddBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func union(
                _ query: MixpanelIngestionContracts.API.Engage.Request.UnionQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.UnionBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func append(
                _ query: MixpanelIngestionContracts.API.Engage.Request.AppendQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.AppendBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func remove(
                _ query: MixpanelIngestionContracts.API.Engage.Request.RemoveQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.RemoveBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func unset(
                _ query: MixpanelIngestionContracts.API.Engage.Request.UnsetQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.UnsetBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func batch(_ query: MixpanelIngestionContracts.API.Engage.Request.BatchQuery, _ request: String) async throws(Mixpanel.Ingestion.Failure) -> String
            func delete(
                _ query: MixpanelIngestionContracts.API.Engage.Request.DeleteQuery,
                _ request: [MixpanelIngestionContracts.API.Engage.Request.DeleteBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
        }
    }
}

extension MixpanelIngestionContracts.API.Engage: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Engage.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.SetQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.SetBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.SetOnce: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.SetOnceQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.SetOnceBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.AddQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.AddBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Union: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.UnionQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.UnionBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.AppendQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.AppendBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.RemoveQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.RemoveBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Unset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.UnsetQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.UnsetBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Batch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.BatchQuery.self)
        HTTP.Body.json(String.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "engage"
        HTTP.Query.form(MixpanelIngestionContracts.API.Engage.Request.DeleteQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Engage.Request.DeleteBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Engage {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$set")
        public var set: JSON

        public init(token: String, distinctId: String, set: JSON) {
            self.token = token
            self.distinctId = distinctId
            self.set = set
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetOnceQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetOnceBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$set_once")
        public var setOnce: JSON

        public init(token: String, distinctId: String, setOnce: JSON) {
            self.token = token
            self.distinctId = distinctId
            self.setOnce = setOnce
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$add")
        public var add: [String: Double]

        public init(token: String, distinctId: String, add: [String: Double]) {
            self.token = token
            self.distinctId = distinctId
            self.add = add
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnionQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnionBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$union")
        public var union: [String: [MixpanelIngestionContracts.API.Engage.Request.UnionBody.Union]]

        public init(token: String, distinctId: String, union: [String: [MixpanelIngestionContracts.API.Engage.Request.UnionBody.Union]]) {
            self.token = token
            self.distinctId = distinctId
            self.union = union
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AppendQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$append")
        public var append: JSON

        public init(token: String, distinctId: String, append: JSON) {
            self.token = token
            self.distinctId = distinctId
            self.append = append
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$remove")
        public var remove: JSON

        public init(token: String, distinctId: String, remove: JSON) {
            self.token = token
            self.distinctId = distinctId
            self.remove = remove
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnsetQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsetBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$unset")
        public var unset: [String]

        public init(token: String, distinctId: String, unset: [String]) {
            self.token = token
            self.distinctId = distinctId
            self.unset = unset
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var strict: Int64?
        public var verbose: Int64?
        public var callback: String?

        public init(strict: Int64? = nil, verbose: Int64? = nil, callback: String? = nil) {
            self.strict = strict
            self.verbose = verbose
            self.callback = callback
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$distinct_id")
        public var distinctId: String
        @Named("$delete")
        public var delete: String?
        @Named("$ignore_alias")
        public var ignoreAlias: Bool?

        public init(token: String, distinctId: String, delete: String? = nil, ignoreAlias: Bool? = nil) {
            self.token = token
            self.distinctId = distinctId
            self.delete = delete
            self.ignoreAlias = ignoreAlias
        }
    }
}

extension MixpanelIngestionContracts.API.Engage.Request.UnionBody.Union {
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

extension MixpanelIngestionContracts.API.Engage.Request.UnionBody {
    public enum Union: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
