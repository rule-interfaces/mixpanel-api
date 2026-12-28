public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSet: Hashable, Sendable, JSON.Coded {
        public var variants: [Mixpanel.Ingestion.Variant]
        public var rollout: [Mixpanel.Ingestion.Rollout]
        public var test: Mixpanel.Ingestion.TestUsers?

        public init(variants: [Mixpanel.Ingestion.Variant], rollout: [Mixpanel.Ingestion.Rollout], test: Mixpanel.Ingestion.TestUsers? = nil) {
            self.variants = variants
            self.rollout = rollout
            self.test = test
        }
    }
}
