public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var serviceAccounts: MixpanelContracts.API.Organizations.ServiceAccounts { get }
        }
    }
}

extension MixpanelContracts.API.Organizations: HTTP.Interface {}
