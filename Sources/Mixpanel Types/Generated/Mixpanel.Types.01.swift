public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationTag: Hashable, Sendable, JSON.Coded {
        public var id: Double?
        public var name: String?
        public var projectId: Double?
        public var hasAnnotations: Bool?

        public init(id: Double? = nil, name: String? = nil, projectId: Double? = nil, hasAnnotations: Bool? = nil) {
            self.id = id
            self.name = name
            self.projectId = projectId
            self.hasAnnotations = hasAnnotations
        }
    }
}
