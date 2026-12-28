public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollout: Hashable, Sendable, JSON.Coded {
        public var rolloutPercentage: Double
        public var cohortHash: String?
        public var runtimeEvaluationRule: JSON?
        public var runtimeEvaluationDefinition: JSON?
        public var variantSplits: [String: Double]?
        public var variantOverride: Mixpanel.Ingestion.VariantOverride?

        public init(
            rolloutPercentage: Double,
            cohortHash: String? = nil,
            runtimeEvaluationRule: JSON? = nil,
            runtimeEvaluationDefinition: JSON? = nil,
            variantSplits: [String: Double]? = nil,
            variantOverride: Mixpanel.Ingestion.VariantOverride? = nil
        ) {
            self.rolloutPercentage = rolloutPercentage
            self.cohortHash = cohortHash
            self.runtimeEvaluationRule = runtimeEvaluationRule
            self.runtimeEvaluationDefinition = runtimeEvaluationDefinition
            self.variantSplits = variantSplits
            self.variantOverride = variantOverride
        }
    }
}
