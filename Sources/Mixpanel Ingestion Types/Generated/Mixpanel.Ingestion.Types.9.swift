public import JSON
public import JSON_Macros

extension Mixpanel.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantOverride: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}
