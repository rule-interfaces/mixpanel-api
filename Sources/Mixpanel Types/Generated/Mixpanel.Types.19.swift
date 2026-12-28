public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarehouseImport: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var importType: Mixpanel.WarehouseImport.ImportType?
        public var syncMode: Mixpanel.WarehouseImport.SyncMode?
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

        public init(
            id: Int64? = nil,
            importType: Mixpanel.WarehouseImport.ImportType? = nil,
            syncMode: Mixpanel.WarehouseImport.SyncMode? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creatorId: Int64? = nil,
            creatorName: String? = nil,
            creatorEmail: String? = nil,
            warehouseSourceId: Int64? = nil,
            tableParams: JSON? = nil,
            paused: Bool? = nil,
            runEvery: Int64? = nil,
            lastDispatch: Int64? = nil,
            isDeleted: Bool? = nil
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
        }
    }
}

extension Mixpanel.WarehouseImport.ImportType {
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

extension Mixpanel.WarehouseImport.SyncMode {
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

extension Mixpanel.WarehouseImport {
    public enum ImportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventSync
        case eventStream
        case people
        case groups
        case lookupTable
        case other(String)
    }
}

extension Mixpanel.WarehouseImport {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeBased
        case mirrorMode
        case fullSync
        case oneTime
        case other(String)
    }
}
