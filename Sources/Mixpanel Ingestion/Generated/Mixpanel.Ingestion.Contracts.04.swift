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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func set(
                _ query: MixpanelIngestionContracts.API.Groups.Request.SetQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.SetBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func setOnce(
                _ query: MixpanelIngestionContracts.API.Groups.Request.SetOnceQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.SetOnceBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func unset(
                _ query: MixpanelIngestionContracts.API.Groups.Request.UnsetQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.UnsetBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func remove(
                _ query: MixpanelIngestionContracts.API.Groups.Request.RemoveQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.RemoveBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func union(
                _ query: MixpanelIngestionContracts.API.Groups.Request.UnionQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.UnionBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
            func batch(_ query: MixpanelIngestionContracts.API.Groups.Request.BatchQuery, _ request: String) async throws(Mixpanel.Ingestion.Failure) -> String
            func delete(
                _ query: MixpanelIngestionContracts.API.Groups.Request.DeleteQuery,
                _ request: [MixpanelIngestionContracts.API.Groups.Request.DeleteBody]
            ) async throws(Mixpanel.Ingestion.Failure) -> String
        }
    }
}

extension MixpanelIngestionContracts.API.Groups: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Groups.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.SetQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.SetBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.SetOnce: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.SetOnceQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.SetOnceBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.Unset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.UnsetQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.UnsetBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.RemoveQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.RemoveBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.Union: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.UnionQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.UnionBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.Batch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.BatchQuery.self)
        HTTP.Body.json(String.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "groups"
        HTTP.Query.form(MixpanelIngestionContracts.API.Groups.Request.DeleteQuery.self)
        HTTP.Body.json([MixpanelIngestionContracts.API.Groups.Request.DeleteBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Mixpanel.Ingestion.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Mixpanel.Ingestion.Failure.refusal)
    }
}

extension MixpanelIngestionContracts.API.Groups {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$set")
        public var set: JSON

        public init(token: String, groupKey: String, groupId: String, set: JSON) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.set = set
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetOnceQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetOnceBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$set_once")
        public var setOnce: JSON

        public init(token: String, groupKey: String, groupId: String, setOnce: JSON) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.setOnce = setOnce
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnsetQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsetBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$unset")
        public var unset: [String]

        public init(token: String, groupKey: String, groupId: String, unset: [String]) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.unset = unset
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$remove")
        public var remove: JSON

        public init(token: String, groupKey: String, groupId: String, remove: JSON) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.remove = remove
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnionQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnionBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$union")
        public var union: [String: [MixpanelIngestionContracts.API.Groups.Request.UnionBody.Union]]

        public init(token: String, groupKey: String, groupId: String, union: [String: [MixpanelIngestionContracts.API.Groups.Request.UnionBody.Union]]) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.union = union
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchQuery: Hashable, Sendable, Form.Coded {
        public var ip: Int64?
        public var strict: Int64?
        public var verbose: Int64?

        public init(ip: Int64? = nil, strict: Int64? = nil, verbose: Int64? = nil) {
            self.ip = ip
            self.strict = strict
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var verbose: Int64?

        public init(verbose: Int64? = nil) {
            self.verbose = verbose
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBody: Hashable, Sendable, JSON.Coded {
        @Named("$token")
        public var token: String
        @Named("$group_key")
        public var groupKey: String
        @Named("$group_id")
        public var groupId: String
        @Named("$delete")
        public var delete: String?

        public init(token: String, groupKey: String, groupId: String, delete: String? = nil) {
            self.token = token
            self.groupKey = groupKey
            self.groupId = groupId
            self.delete = delete
        }
    }
}

extension MixpanelIngestionContracts.API.Groups.Request.UnionBody.Union {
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

extension MixpanelIngestionContracts.API.Groups.Request.UnionBody {
    public enum Union: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
