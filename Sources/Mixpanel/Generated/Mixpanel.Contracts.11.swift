public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Projects.WarehouseSources.Imports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManualSync: ManualSync.Interface, Sendable {
        public protocol Interface {
            func run(projectId: Int64, importId: Int64, _ request: JSON) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
        \.importId
        "manual-sync"
        HTTP.Body.json(JSON.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run.Results?

        public init(status: String? = nil, results: MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run.Results? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var runId: String?

        public init(runId: String? = nil) {
            self.runId = runId
        }
    }
}
