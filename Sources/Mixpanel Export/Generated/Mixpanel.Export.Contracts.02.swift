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
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request.ListQuery) async throws(Mixpanel.Export.Failure) -> JSON
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Jobs: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/nessie/pipeline/jobs"
        HTTP.Query.form(MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request.ListQuery.self)
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Jobs {
    public enum Request {}
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Int64

        public init(projectId: Int64) {
            self.projectId = projectId
        }
    }
}
