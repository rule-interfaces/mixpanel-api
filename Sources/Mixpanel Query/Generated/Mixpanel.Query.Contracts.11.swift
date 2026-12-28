public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelQueryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var query: MixpanelQueryContracts.API.Stream.Query { get }
        }
    }
}

extension MixpanelQueryContracts.API.Stream: HTTP.Interface {}
