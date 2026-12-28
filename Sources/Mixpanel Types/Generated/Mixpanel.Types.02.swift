public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: [Mixpanel.AnnotationsEntry]

        public init(status: String, results: [Mixpanel.AnnotationsEntry]) {
            self.status = status
            self.results = results
        }
    }
}
