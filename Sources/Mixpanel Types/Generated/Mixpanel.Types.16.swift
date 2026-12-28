public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksParams: Hashable, Sendable, JSON.Coded {
        public var exportClusterConfig: Mixpanel.DatabricksClusterConfig?

        public init(exportClusterConfig: Mixpanel.DatabricksClusterConfig? = nil) {
            self.exportClusterConfig = exportClusterConfig
        }
    }
}
