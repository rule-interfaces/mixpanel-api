public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var featureFlags: MixpanelContracts.API.Projects.Workspaces.FeatureFlags { get }
        }
    }
}

extension MixpanelContracts.API.Projects.Workspaces: HTTP.Interface {}
