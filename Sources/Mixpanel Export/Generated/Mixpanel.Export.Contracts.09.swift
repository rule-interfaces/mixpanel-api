public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API.Nessie.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeline: Timeline.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request.GetQuery) async throws(Mixpanel.Export.Failure) -> JSON
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Timeline: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/nessie/pipeline/timeline"
        HTTP.Query.form(MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request.GetQuery.self)
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Timeline {
    public enum Request {}
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64
        public var name: String?

        public init(projectId: Int64, name: String? = nil) {
            self.projectId = projectId
            self.name = name
        }
    }
}
