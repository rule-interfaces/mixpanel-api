public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagementRollout: Hashable, Sendable, JSON.Coded {
        public var rolloutPercentage: Double
        public var variantSplits: [String: Double]
        public var name: String?
        public var cohortDefinition: JSON?
        public var runtimeEvaluationDefinition: JSON?
        public var runtimeEvaluationRule: JSON?
        public var runtimeEventRule: Mixpanel.RuntimeEventRule?
        public var cohortHash: String?
        public var variantOverride: Mixpanel.ManagementVariantOverride?

        public init(
            rolloutPercentage: Double,
            variantSplits: [String: Double],
            name: String? = nil,
            cohortDefinition: JSON? = nil,
            runtimeEvaluationDefinition: JSON? = nil,
            runtimeEvaluationRule: JSON? = nil,
            runtimeEventRule: Mixpanel.RuntimeEventRule? = nil,
            cohortHash: String? = nil,
            variantOverride: Mixpanel.ManagementVariantOverride? = nil
        ) {
            self.rolloutPercentage = rolloutPercentage
            self.variantSplits = variantSplits
            self.name = name
            self.cohortDefinition = cohortDefinition
            self.runtimeEvaluationDefinition = runtimeEvaluationDefinition
            self.runtimeEvaluationRule = runtimeEvaluationRule
            self.runtimeEventRule = runtimeEventRule
            self.cohortHash = cohortHash
            self.variantOverride = variantOverride
        }
    }
}
