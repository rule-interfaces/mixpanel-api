public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var annotations: MixpanelContracts.API.Projects.Annotations { get }
            var workspaces: MixpanelContracts.API.Projects.Workspaces { get }
            var schemas: MixpanelContracts.API.Projects.Schemas { get }
            var serviceAccounts: MixpanelContracts.API.Projects.ServiceAccounts { get }
            var warehouseSources: MixpanelContracts.API.Projects.WarehouseSources { get }
        }
    }
}

extension MixpanelContracts.API.Projects: HTTP.Interface {}
