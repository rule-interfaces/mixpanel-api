public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataRetrievals: DataRetrievals.Interface, Sendable {
        public protocol Interface {
            var v3: MixpanelContracts.API.DataRetrievals.V3 { get }
        }
    }
}

extension MixpanelContracts.API.DataRetrievals: HTTP.Interface {}
