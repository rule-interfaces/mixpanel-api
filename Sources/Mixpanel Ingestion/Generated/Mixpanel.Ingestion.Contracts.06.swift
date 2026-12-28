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

extension MixpanelIngestionContracts.API.Flags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Definitions: Definitions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelIngestionContracts.API.Flags.Definitions.Request.GetQuery) async throws(Mixpanel.Ingestion.Failure) -> Mixpanel.Ingestion.FlagDefinitionsResponse
        }
    }
}

extension MixpanelIngestionContracts.API.Flags.Definitions: HTTP.Interface {}

extension MixpanelIngestionContracts.API.Flags.Definitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "flags/definitions"
        HTTP.Query.form(MixpanelIngestionContracts.API.Flags.Definitions.Request.GetQuery.self)
    }
}

extension MixpanelIngestionContracts.API.Flags.Definitions {
    public enum Request {}
}

extension MixpanelIngestionContracts.API.Flags.Definitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String?
        public var projectId: String?

        public init(token: String? = nil, projectId: String? = nil) {
            self.token = token
            self.projectId = projectId
        }
    }
}
