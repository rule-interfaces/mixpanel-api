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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports/groups"
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.ImportType
        public var warehouseSourceId: Int64
        public var tableParams: JSON
        public var groupKey: String
        public var groupIdColumn: String
        public var syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode
        public var runEvery: Int64?
        public var insertTimeColumnName: String?
        public var jsonPropertiesColumnName: String?
        public var propertyMappings: [String: String]?
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(
            warehouseSourceId: Int64,
            tableParams: JSON,
            groupKey: String,
            groupIdColumn: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode,
            runEvery: Int64? = nil,
            insertTimeColumnName: String? = nil,
            jsonPropertiesColumnName: String? = nil,
            propertyMappings: [String: String]? = nil,
            databricksParams: Mixpanel.DatabricksParams? = nil
        ) {
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.groupKey = groupKey
            self.groupIdColumn = groupIdColumn
            self.syncMode = syncMode
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
            self.importType = .groups
        }

        private init(
            importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.ImportType,
            warehouseSourceId: Int64,
            tableParams: JSON,
            groupKey: String,
            groupIdColumn: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode,
            runEvery: Int64?,
            insertTimeColumnName: String?,
            jsonPropertiesColumnName: String?,
            propertyMappings: [String: String]?,
            databricksParams: Mixpanel.DatabricksParams?
        ) {
            self.importType = importType
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.groupKey = groupKey
            self.groupIdColumn = groupIdColumn
            self.syncMode = syncMode
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Reply {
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

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.ImportType {
    public var description: String { rawValue }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "time_based": .timeBased
            case "mirror_mode": .mirrorMode
            case "full_sync": .fullSync
            case "one_time": .oneTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeBased: "time_based"
        case .mirrorMode: "mirror_mode"
        case .fullSync: "full_sync"
        case .oneTime: "one_time"
        case .other(let value): value
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create {
    public enum ImportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groups
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeBased
        case mirrorMode
        case fullSync
        case oneTime
        case other(String)
    }
}
