public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelIngestionContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var `import`: MixpanelIngestionContracts.API.Import { get }
            var track: MixpanelIngestionContracts.API.Track { get }
            var engage: MixpanelIngestionContracts.API.Engage { get }
            var groups: MixpanelIngestionContracts.API.Groups { get }
            var lookupTables: MixpanelIngestionContracts.API.LookupTables { get }
            var flags: MixpanelIngestionContracts.API.Flags { get }
        }
    }
}

extension MixpanelIngestionContracts.API: HTTP.Interface {}
