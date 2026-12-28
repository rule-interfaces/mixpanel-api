public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementRuleSet: Hashable, Sendable, JSON.Coded {
        public var variants: [Mixpanel.ManagementVariant]
        public var rollout: [Mixpanel.ManagementRollout]
        public var test: [String: [String: String]]?

        public init(variants: [Mixpanel.ManagementVariant], rollout: [Mixpanel.ManagementRollout], test: [String: [String: String]]? = nil) {
            self.variants = variants
            self.rollout = rollout
            self.test = test
        }
    }
}
