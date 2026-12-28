public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var experiments: MixpanelContracts.API.Workspaces.Experiments { get }
        }
    }
}

extension MixpanelContracts.API.Workspaces: HTTP.Interface {}
