public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}
