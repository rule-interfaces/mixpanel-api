public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Projects.Annotations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Int64) async throws(Mixpanel.Failure) -> [Mixpanel.AnnotationTag]
            func create(projectId: Int64, _ request: MixpanelContracts.API.Projects.Annotations.Tags.Request.Create) async throws(Mixpanel.Failure) -> Mixpanel.AnnotationTag
        }
    }
}

extension MixpanelContracts.API.Projects.Annotations.Tags: HTTP.Interface {}

extension MixpanelContracts.API.Projects.Annotations.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/projects"
        \.projectId
        "annotations/tags"
    }
}

extension MixpanelContracts.API.Projects.Annotations.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/projects"
        \.projectId
        "annotations/tags"
        HTTP.Body.json(MixpanelContracts.API.Projects.Annotations.Tags.Request.Create.self)
    }
}

extension MixpanelContracts.API.Projects.Annotations.Tags {
    public enum Request {}
}

extension MixpanelContracts.API.Projects.Annotations.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
