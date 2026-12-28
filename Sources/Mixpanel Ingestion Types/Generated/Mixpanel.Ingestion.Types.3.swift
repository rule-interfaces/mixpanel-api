public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentationFlagMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var key: String
        public var status: Mixpanel.Ingestion.ExperimentationFlagMetadata.Status
        public var projectId: Int32
        public var workspaceId: Int64
        public var ruleset: Mixpanel.Ingestion.RuleSet
        public var context: String
        public var experimentId: String?
        public var isExperimentActive: Bool?

        public init(
            id: String,
            name: String,
            key: String,
            status: Mixpanel.Ingestion.ExperimentationFlagMetadata.Status,
            projectId: Int32,
            workspaceId: Int64,
            ruleset: Mixpanel.Ingestion.RuleSet,
            context: String,
            experimentId: String? = nil,
            isExperimentActive: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.key = key
            self.status = status
            self.projectId = projectId
            self.workspaceId = workspaceId
            self.ruleset = ruleset
            self.context = context
            self.experimentId = experimentId
            self.isExperimentActive = isExperimentActive
        }
    }
}

extension Mixpanel.Ingestion.ExperimentationFlagMetadata.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Mixpanel.Ingestion.ExperimentationFlagMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case archived
        case other(String)
    }
}
