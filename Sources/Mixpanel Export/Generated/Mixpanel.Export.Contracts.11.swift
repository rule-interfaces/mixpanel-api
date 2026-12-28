public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelExportContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nessie: Nessie.Interface, Sendable {
        public protocol Interface {
            var pipeline: MixpanelExportContracts.API.Nessie.Pipeline { get }
        }
    }
}

extension MixpanelExportContracts.API.Nessie: HTTP.Interface {}
