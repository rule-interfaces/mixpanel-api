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
    public struct People: People.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports/people"
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.ImportType
        public var warehouseSourceId: Int64
        public var tableParams: JSON
        public var userColumnName: String
        public var syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode
        public var jsonPropertiesColumnName: String?
        public var runEvery: Int64?
        public var insertTimeColumnName: String?
        public var propertyMappings: [String: String]?
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(
            warehouseSourceId: Int64,
            tableParams: JSON,
            userColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode,
            jsonPropertiesColumnName: String? = nil,
            runEvery: Int64? = nil,
            insertTimeColumnName: String? = nil,
            propertyMappings: [String: String]? = nil,
            databricksParams: Mixpanel.DatabricksParams? = nil
        ) {
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.userColumnName = userColumnName
            self.syncMode = syncMode
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
            self.importType = .people
        }

        private init(
            importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.ImportType,
            warehouseSourceId: Int64,
            tableParams: JSON,
            userColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode,
            jsonPropertiesColumnName: String?,
            runEvery: Int64?,
            insertTimeColumnName: String?,
            propertyMappings: [String: String]?,
            databricksParams: Mixpanel.DatabricksParams?
        ) {
            self.importType = importType
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.userColumnName = userColumnName
            self.syncMode = syncMode
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Reply {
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

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.ImportType {
    public var description: String { rawValue }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode {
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

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create {
    public enum ImportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case people
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeBased
        case mirrorMode
        case fullSync
        case oneTime
        case other(String)
    }
}
