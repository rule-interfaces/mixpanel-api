public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WarehouseSources: WarehouseSources.Interface, Sendable {
        public protocol Interface {
            var imports: MixpanelContracts.API.Projects.WarehouseSources.Imports { get }
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources: HTTP.Interface {}
