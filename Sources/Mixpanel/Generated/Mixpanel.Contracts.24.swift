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
public import Mixpanel_Types

extension MixpanelContracts.API.DataDeletions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MixpanelContracts.API.DataDeletions.V3.Request.CreateQuery,
                _ request: MixpanelContracts.API.DataDeletions.V3.Request.Create
            ) async throws(Mixpanel.Failure) -> Mixpanel.JobCreated
            func get(trackingId: String, _ query: MixpanelContracts.API.DataDeletions.V3.Request.GetQuery) async throws(Mixpanel.Failure) -> Mixpanel.CheckDeletionResponse
            func delete(trackingId: String, _ query: MixpanelContracts.API.DataDeletions.V3.Request.DeleteQuery) async throws(Mixpanel.Failure)
        }
    }
}

extension MixpanelContracts.API.DataDeletions.V3: HTTP.Interface {}

extension MixpanelContracts.API.DataDeletions.V3.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/data-deletions/v3.0"
        HTTP.Query.form(MixpanelContracts.API.DataDeletions.V3.Request.CreateQuery.self)
        HTTP.Body.json(MixpanelContracts.API.DataDeletions.V3.Request.Create.self)
    }
}

extension MixpanelContracts.API.DataDeletions.V3.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/data-deletions/v3.0"
        \.trackingId
        HTTP.Query.form(MixpanelContracts.API.DataDeletions.V3.Request.GetQuery.self)
    }
}

extension MixpanelContracts.API.DataDeletions.V3.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/data-deletions/v3.0"
        \.trackingId
        HTTP.Query.form(MixpanelContracts.API.DataDeletions.V3.Request.DeleteQuery.self)
    }
}

extension MixpanelContracts.API.DataDeletions.V3 {
    public enum Request {}
}

extension MixpanelContracts.API.DataDeletions.V3.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension MixpanelContracts.API.DataDeletions.V3.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var distinctIds: [String]?
        public var complianceType: String?

        public init(distinctIds: [String]? = nil, complianceType: String? = nil) {
            self.distinctIds = distinctIds
            self.complianceType = complianceType
        }
    }
}

extension MixpanelContracts.API.DataDeletions.V3.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension MixpanelContracts.API.DataDeletions.V3.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
