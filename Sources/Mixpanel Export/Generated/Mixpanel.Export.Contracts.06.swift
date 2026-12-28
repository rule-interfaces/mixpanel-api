public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API.Nessie.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pause: Pause.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request.Create) async throws(Mixpanel.Export.Failure)
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Pause: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Pause.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/nessie/pipeline/pause"
        HTTP.Body.form(MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request.Create.self)
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Pause {
    public enum Request {}
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var projectId: Double?

        public init(name: String, projectId: Double? = nil) {
            self.name = name
            self.projectId = projectId
        }
    }
}
