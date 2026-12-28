public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mixpanel_Export_Types

extension MixpanelExportContracts.API.Nessie.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mixpanel.Export.Failure) -> JSON
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline.Create: HTTP.Interface {}

extension MixpanelExportContracts.API.Nessie.Pipeline.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/nessie/pipeline/create"
    }
}
