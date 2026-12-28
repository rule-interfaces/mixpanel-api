public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataDeletions: DataDeletions.Interface, Sendable {
        public protocol Interface {
            var v3: MixpanelContracts.API.DataDeletions.V3 { get }
        }
    }
}

extension MixpanelContracts.API.DataDeletions: HTTP.Interface {}
