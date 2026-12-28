public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelQueryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cohorts: Cohorts.Interface, Sendable {
        public protocol Interface {
            var list: MixpanelQueryContracts.API.Cohorts.List { get }
        }
    }
}

extension MixpanelQueryContracts.API.Cohorts: HTTP.Interface {}
