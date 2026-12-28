public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelExportContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var export: MixpanelExportContracts.API.Export { get }
            var nessie: MixpanelExportContracts.API.Nessie { get }
        }
    }
}

extension MixpanelExportContracts.API: HTTP.Interface {}
