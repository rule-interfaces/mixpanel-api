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
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Int64, importId: Int64) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Reply.List
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.History: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
        \.importId
        "history"
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.History {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: Mixpanel.ImportJobHistory?

        public init(status: String? = nil, results: Mixpanel.ImportJobHistory? = nil) {
            self.status = status
            self.results = results
        }
    }
}
