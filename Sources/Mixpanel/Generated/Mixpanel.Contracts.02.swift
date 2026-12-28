import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            var tags: MixpanelContracts.API.Projects.Annotations.Tags { get }
            func list(projectId: Int64, _ query: MixpanelContracts.API.Projects.Annotations.Request.ListQuery) async throws(Mixpanel.Failure) -> Mixpanel.ListAnnotationsResponse
            func create(projectId: Int64, _ request: MixpanelContracts.API.Projects.Annotations.Request.Create) async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse
            func get(projectId: Int64, annotationId: Double) async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse
            func update(projectId: Int64, annotationId: Double, _ request: MixpanelContracts.API.Projects.Annotations.Request.Update) async throws(Mixpanel.Failure) -> Mixpanel.GetAnnotationsResponse
            func delete(projectId: Int64, annotationId: Double) async throws(Mixpanel.Failure) -> Mixpanel.DeleteAnnotationsResponse
        }
    }
}

extension MixpanelContracts.API.Projects.Annotations: HTTP.Interface {}

extension MixpanelContracts.API.Projects.Annotations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "annotations"
        HTTP.Query.form(MixpanelContracts.API.Projects.Annotations.Request.ListQuery.self)
    }
}

extension MixpanelContracts.API.Projects.Annotations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "annotations"
        HTTP.Body.json(MixpanelContracts.API.Projects.Annotations.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.Annotations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/app/projects/{}/annotations/tags")
        "api/app/projects"
        \.projectId
        "annotations"
        \.annotationId
    }
}

extension MixpanelContracts.API.Projects.Annotations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/app/projects"
        \.projectId
        "annotations"
        \.annotationId
        HTTP.Body.json(MixpanelContracts.API.Projects.Annotations.Request.Update.self)
    }
}

extension MixpanelContracts.API.Projects.Annotations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/projects"
        \.projectId
        "annotations"
        \.annotationId
    }
}

extension MixpanelContracts.API.Projects.Annotations {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.Annotations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("fromDate")
        public var fromDate: String?
        @Named("toDate")
        public var toDate: String?

        public init(fromDate: String? = nil, toDate: String? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}

extension MixpanelContracts.API.Projects.Annotations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var description: String?
        public var tags: [Double]?

        public init(date: String? = nil, description: String? = nil, tags: [Double]? = nil) {
            self.date = date
            self.description = description
            self.tags = tags
        }
    }
}

extension MixpanelContracts.API.Projects.Annotations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var tags: [Double]?

        public init(description: String? = nil, tags: [Double]? = nil) {
            self.description = description
            self.tags = tags
        }
    }
}
