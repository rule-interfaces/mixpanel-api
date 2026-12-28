public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDefinitionsResponse: Hashable, Sendable, JSON.Coded {
        public var flags: [Mixpanel.Ingestion.ExperimentationFlagMetadata]

        public init(flags: [Mixpanel.Ingestion.ExperimentationFlagMetadata]) {
            self.flags = flags
        }
    }
}
