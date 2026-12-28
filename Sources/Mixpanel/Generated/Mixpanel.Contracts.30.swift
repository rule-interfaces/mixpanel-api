public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: MixpanelContracts.API.Projects { get }
            var workspaces: MixpanelContracts.API.Workspaces { get }
            var dataRetrievals: MixpanelContracts.API.DataRetrievals { get }
            var dataDeletions: MixpanelContracts.API.DataDeletions { get }
            var organizations: MixpanelContracts.API.Organizations { get }
        }
    }
}

extension MixpanelContracts.API: HTTP.Interface {}
