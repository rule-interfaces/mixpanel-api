import Coder_Macros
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
    public struct LookupTable: LookupTable.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports/lookup-table"
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.ImportType
        public var warehouseSourceId: Int64
        public var tableParams: JSON
        public var mixpanelProperty: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty
        public var propertyKeyColumnName: String
        public var syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode
        public var runEvery: Int64?
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(
            warehouseSourceId: Int64,
            tableParams: JSON,
            mixpanelProperty: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty,
            propertyKeyColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode,
            runEvery: Int64? = nil,
            databricksParams: Mixpanel.DatabricksParams? = nil
        ) {
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.mixpanelProperty = mixpanelProperty
            self.propertyKeyColumnName = propertyKeyColumnName
            self.syncMode = syncMode
            self.runEvery = runEvery
            self.databricksParams = databricksParams
            self.importType = .lookupTable
        }

        private init(
            importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.ImportType,
            warehouseSourceId: Int64,
            tableParams: JSON,
            mixpanelProperty: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty,
            propertyKeyColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode,
            runEvery: Int64?,
            databricksParams: Mixpanel.DatabricksParams?
        ) {
            self.importType = importType
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.mixpanelProperty = mixpanelProperty
            self.propertyKeyColumnName = propertyKeyColumnName
            self.syncMode = syncMode
            self.runEvery = runEvery
            self.databricksParams = databricksParams
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var results: Mixpanel.WarehouseImportDetail?

        public init(status: String? = nil, results: Mixpanel.WarehouseImportDetail? = nil) {
            self.status = status
            self.results = results
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.ImportType {
    public var description: String { rawValue }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case user
        case other(String)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_sync": .fullSync
            case "one_time": .oneTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullSync: "full_sync"
        case .oneTime: "one_time"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create {
    public enum ImportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lookupTable = "lookup_table"
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MixpanelProperty: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("resourceType")
        public var resourceType: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty.ResourceType
        @Named("customPropertyId")
        public var customPropertyId: Int64?

        public init(value: String, resourceType: MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty.ResourceType, customPropertyId: Int64? = nil) {
            self.value = value
            self.resourceType = resourceType
            self.customPropertyId = customPropertyId
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullSync
        case oneTime
        case other(String)
    }
}
