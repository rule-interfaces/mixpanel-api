public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseImportDetail: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var importType: Mixpanel.WarehouseImportDetail.ImportType?
        public var syncMode: Mixpanel.WarehouseImportDetail.SyncMode?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creatorId: Int64?
        public var creatorName: String?
        public var creatorEmail: String?
        public var warehouseSourceId: Int64?
        public var tableParams: JSON?
        public var paused: Bool?
        public var runEvery: Int64?
        public var lastDispatch: Int64?
        public var isDeleted: Bool?
        public var eventName: String?
        public var eventColumnName: String?
        public var timeColumnName: String?
        public var userColumnName: String?
        public var insertTimeColumnName: String?
        public var propertyMappings: [String: String]?
        public var groupKey: String?
        public var groupIdColumn: String?
        public var databricksParams: Mixpanel.DatabricksParams?

        public init(
            id: Int64? = nil,
            importType: Mixpanel.WarehouseImportDetail.ImportType? = nil,
            syncMode: Mixpanel.WarehouseImportDetail.SyncMode? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creatorId: Int64? = nil,
            creatorName: String? = nil,
            creatorEmail: String? = nil,
            warehouseSourceId: Int64? = nil,
            tableParams: JSON? = nil,
            paused: Bool? = nil,
            runEvery: Int64? = nil,
            lastDispatch: Int64? = nil,
            isDeleted: Bool? = nil,
            eventName: String? = nil,
            eventColumnName: String? = nil,
            timeColumnName: String? = nil,
            userColumnName: String? = nil,
            insertTimeColumnName: String? = nil,
            propertyMappings: [String: String]? = nil,
            groupKey: String? = nil,
            groupIdColumn: String? = nil,
            databricksParams: Mixpanel.DatabricksParams? = nil
        ) {
            self.id = id
            self.importType = importType
            self.syncMode = syncMode
            self.created = created
            self.creatorId = creatorId
            self.creatorName = creatorName
            self.creatorEmail = creatorEmail
            self.warehouseSourceId = warehouseSourceId
            self.tableParams = tableParams
            self.paused = paused
            self.runEvery = runEvery
            self.lastDispatch = lastDispatch
            self.isDeleted = isDeleted
            self.eventName = eventName
            self.eventColumnName = eventColumnName
            self.timeColumnName = timeColumnName
            self.userColumnName = userColumnName
            self.insertTimeColumnName = insertTimeColumnName
            self.propertyMappings = propertyMappings
            self.groupKey = groupKey
            self.groupIdColumn = groupIdColumn
            self.databricksParams = databricksParams
        }
    }
}

extension Mixpanel.WarehouseImportDetail.ImportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event_sync": .eventSync
            case "event_stream": .eventStream
            case "people": .people
            case "groups": .groups
            case "lookup_table": .lookupTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventSync: "event_sync"
        case .eventStream: "event_stream"
        case .people: "people"
        case .groups: "groups"
        case .lookupTable: "lookup_table"
        case .other(let value): value
        }
    }
}

extension Mixpanel.WarehouseImportDetail.SyncMode {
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

extension Mixpanel.WarehouseImportDetail {
    public enum ImportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventSync
        case eventStream
        case people
        case groups
        case lookupTable
        case other(String)
    }
}

extension Mixpanel.WarehouseImportDetail {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeBased
        case mirrorMode
        case fullSync
        case oneTime
        case other(String)
    }
}
