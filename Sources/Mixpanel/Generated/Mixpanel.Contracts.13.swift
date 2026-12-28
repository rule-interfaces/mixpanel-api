public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Projects.WarehouseSources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            var eventStream: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream { get }
            var people: MixpanelContracts.API.Projects.WarehouseSources.Imports.People { get }
            var groups: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups { get }
            var lookupTable: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable { get }
            var manualSync: MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync { get }
            var history: MixpanelContracts.API.Projects.WarehouseSources.Imports.History { get }
            func list(projectId: Int64) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.List
            func get(projectId: Int64, importId: Int64) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Get
            func update(
                projectId: Int64,
                importId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Update
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Update
            func delete(
                projectId: Int64,
                importId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Delete
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Delete
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
        \.importId
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
        \.importId
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Update.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports"
        \.importId
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Delete.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var paused: Bool
        public var runEvery: Int64
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(paused: Bool, runEvery: Int64, databricksParams: Mixpanel.DatabricksParams? = nil) {
            self.paused = paused
            self.runEvery = runEvery
            self.databricksParams = databricksParams
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleteData: Bool?

        public init(deleteData: Bool? = nil) {
            self.deleteData = deleteData
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: [Mixpanel.WarehouseImport]?

        public init(status: String? = nil, results: [Mixpanel.WarehouseImport]? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: Mixpanel.WarehouseImportDetail?

        public init(status: String? = nil, results: Mixpanel.WarehouseImportDetail? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: Mixpanel.WarehouseImportDetail?

        public init(status: String? = nil, results: Mixpanel.WarehouseImportDetail? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}
