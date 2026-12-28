public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API.Nessie.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelExportContracts.API.Nessie.Pipeline.Status.Request.GetQuery) async throws(Mixpanel.Export.Failure) -> Mixpanel.Export.PipelineStatusResponse
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Status: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/nessie/pipeline/status"
        HTTP.Query.form(MixpanelExportContracts.API.Nessie.Pipeline.Status.Request.GetQuery.self)
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Status {
    public enum Request {}
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var name: String
        public var summary: String?
        public var status: [String]?

        public init(projectId: Int64, name: String, summary: String? = nil, status: [String]? = nil) {
            self.projectId = projectId
            self.name = name
            self.summary = summary
            self.status = status
        }
    }
}
