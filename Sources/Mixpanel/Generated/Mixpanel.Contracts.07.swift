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
    public struct EventStream: EventStream.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: Int64,
                _ request: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create
            ) async throws(Mixpanel.Failure) -> MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Reply.Create
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream: HTTP.Interface {}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "warehouse-sources/imports/event-stream"
        HTTP.Body.json(MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.ImportType
        public var warehouseSourceId: Int64
        public var tableParams: JSON
        public var timeColumnName: String
        public var syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode
        public var eventName: String?
        public var eventColumnName: String?
        public var userColumnName: String?
        public var companyColumnName: String?
        public var deviceColumnName: String?
        public var jsonPropertiesColumnName: String?
        public var insertIdColumnName: String?
        public var runEvery: Int64?
        public var insertTimeColumnName: String?
        public var propertyMappings: [String: String]?
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(
            warehouseSourceId: Int64,
            tableParams: JSON,
            timeColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode,
            eventName: String? = nil,
            eventColumnName: String? = nil,
            userColumnName: String? = nil,
            companyColumnName: String? = nil,
            deviceColumnName: String? = nil,
            jsonPropertiesColumnName: String? = nil,
            insertIdColumnName: String? = nil,
            runEvery: Int64? = nil,
            insertTimeColumnName: String? = nil,
            propertyMappings: [String: String]? = nil,
            databricksParams: Mixpanel.DatabricksParams? = nil
        ) {
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.timeColumnName = timeColumnName
            self.syncMode = syncMode
            self.eventName = eventName
            self.eventColumnName = eventColumnName
            self.userColumnName = userColumnName
            self.companyColumnName = companyColumnName
            self.deviceColumnName = deviceColumnName
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.insertIdColumnName = insertIdColumnName
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
            self.importType = .eventStream
        }

        private init(
            importType: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.ImportType,
            warehouseSourceId: Int64,
            tableParams: JSON,
            timeColumnName: String,
            syncMode: MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode,
            eventName: String?,
            eventColumnName: String?,
            userColumnName: String?,
            companyColumnName: String?,
            deviceColumnName: String?,
            jsonPropertiesColumnName: String?,
            insertIdColumnName: String?,
            runEvery: Int64?,
            insertTimeColumnName: String?,
            propertyMappings: [String: String]?,
            databricksParams: Mixpanel.DatabricksParams?
        ) {
            self.importType = importType
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.timeColumnName = timeColumnName
            self.syncMode = syncMode
            self.eventName = eventName
            self.eventColumnName = eventColumnName
            self.userColumnName = userColumnName
            self.companyColumnName = companyColumnName
            self.deviceColumnName = deviceColumnName
            self.jsonPropertiesColumnName = jsonPropertiesColumnName
            self.insertIdColumnName = insertIdColumnName
            self.runEvery = runEvery
            self.insertTimeColumnName = insertTimeColumnName
            self.propertyMappings = propertyMappings
            self.databricksParams = databricksParams
        }
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream {
    public enum Reply {}
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Reply {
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

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.ImportType {
    public var description: String { rawValue }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode {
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

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create {
    public enum ImportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventStream = "event_stream"
    }
}

extension MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeBased
        case mirrorMode
        case fullSync
        case oneTime
        case other(String)
    }
}
