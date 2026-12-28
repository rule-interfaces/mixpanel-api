public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateFlagsResponse: Hashable, Sendable, JSON.Coded {
        public var flags: [String: Mixpanel.Ingestion.SelectedVariant]

        public init(flags: [String: Mixpanel.Ingestion.SelectedVariant]) {
            self.flags = flags
        }
    }
}
