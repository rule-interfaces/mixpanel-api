public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API.Nessie.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edit: Edit.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mixpanel.Export.Failure)
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Edit: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Edit.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/nessie/pipeline/edit"
    }
}
