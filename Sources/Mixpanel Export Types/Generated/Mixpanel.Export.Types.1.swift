public import JSON
public import JSON_Macros

extension Mixpanel.Export {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportedEvent: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var properties: JSON

        public init(event: String, properties: JSON) {
            self.event = event
            self.properties = properties
        }
    }
}
