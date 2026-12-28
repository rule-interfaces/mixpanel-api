public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mixpanel_Types

extension MixpanelContracts.API.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var archive: MixpanelContracts.API.Workspaces.Experiments.Archive { get }
            var decide: MixpanelContracts.API.Workspaces.Experiments.Decide { get }
            var forceConclude: MixpanelContracts.API.Workspaces.Experiments.ForceConclude { get }
            var launch: MixpanelContracts.API.Workspaces.Experiments.Launch { get }
            func list(workspaceId: Int64) async throws(Mixpanel.Failure) -> Mixpanel.ListExperimentResponse
            func create(workspaceId: Int64, _ request: MixpanelContracts.API.Workspaces.Experiments.Request.Create) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
            func get(workspaceId: Int64, experimentId: String) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
            func update(
                workspaceId: Int64,
                experimentId: String,
                _ request: MixpanelContracts.API.Workspaces.Experiments.Request.Update
            ) async throws(Mixpanel.Failure) -> Mixpanel.SingleExperimentResponse
            func delete(workspaceId: Int64, experimentId: String) async throws(Mixpanel.Failure) -> Mixpanel.DeleteExperimentResponse
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments: HTTP.Interface {}

extension MixpanelContracts.API.Workspaces.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/workspaces"
        \.workspaceId
        "experiments"
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        HTTP.Body.json(MixpanelContracts.API.Workspaces.Experiments.Request.Create.self)
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
        HTTP.Body.json(MixpanelContracts.API.Workspaces.Experiments.Request.Update.self)
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/app/workspaces"
        \.workspaceId
        "experiments"
        \.experimentId
    }
}

extension MixpanelContracts.API.Workspaces.Experiments {
    public enum Request {}
}

extension MixpanelContracts.API.Workspaces.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var hypothesis: String?
        public var settings: JSON?
        public var variants: [JSON]?
        public var metrics: [JSON]?
        public var globalAccessType: String?

        public init(name: String, description: String? = nil, hypothesis: String? = nil, settings: JSON? = nil, variants: [JSON]? = nil, metrics: [JSON]? = nil, globalAccessType: String? = nil) {
            self.name = name
            self.description = description
            self.hypothesis = hypothesis
            self.settings = settings
            self.variants = variants
            self.metrics = metrics
            self.globalAccessType = globalAccessType
        }
    }
}

extension MixpanelContracts.API.Workspaces.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var hypothesis: String?
        public var status: String?
        public var settings: JSON?
        public var variants: [JSON]?
        public var metrics: [JSON]?
        public var startDate: String?
        public var endDate: String?
        public var exposuresCache: JSON?
        public var resultsCache: JSON?
        public var tags: [String]?
        public var globalAccessType: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            hypothesis: String? = nil,
            status: String? = nil,
            settings: JSON? = nil,
            variants: [JSON]? = nil,
            metrics: [JSON]? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            exposuresCache: JSON? = nil,
            resultsCache: JSON? = nil,
            tags: [String]? = nil,
            globalAccessType: String? = nil
        ) {
            self.name = name
            self.description = description
            self.hypothesis = hypothesis
            self.status = status
            self.settings = settings
            self.variants = variants
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
            self.exposuresCache = exposuresCache
            self.resultsCache = resultsCache
            self.tags = tags
            self.globalAccessType = globalAccessType
        }
    }
}
