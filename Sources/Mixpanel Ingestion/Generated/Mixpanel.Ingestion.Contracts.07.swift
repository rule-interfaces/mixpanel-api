public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mixpanel_Ingestion_Types

extension MixpanelIngestionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            var definitions: MixpanelIngestionContracts.API.Flags.Definitions { get }
            func get(_ query: MixpanelIngestionContracts.API.Flags.Request.GetQuery) async throws(Mixpanel.Ingestion.Failure) -> Mixpanel.Ingestion.EvaluateFlagsResponse
        }
    }
}

extension MixpanelIngestionContracts.API.Flags: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Flags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "flags"
        HTTP.Query.form(MixpanelIngestionContracts.API.Flags.Request.GetQuery.self)
    }
}

extension MixpanelIngestionContracts.API.Flags {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var context: String
        public var token: String?
        public var projectId: String?

        public init(context: String, token: String? = nil, projectId: String? = nil) {
            self.context = context
            self.token = token
            self.projectId = projectId
        }
    }
}
