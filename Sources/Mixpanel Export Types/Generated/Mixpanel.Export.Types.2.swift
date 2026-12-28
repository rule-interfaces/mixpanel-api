public import JSON
public import JSON_Macros

extension Mixpanel.Export {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipelineStatusResponse: Hashable, Sendable, JSON.Coded {
        public var canceled: [Mixpanel.Export.PipelineStatusResponse.Canceled]?
        public var retried: [Mixpanel.Export.PipelineStatusResponse.Retried]?
        public var succeeded: [Mixpanel.Export.PipelineStatusResponse.Succeeded]?

        public init(
            canceled: [Mixpanel.Export.PipelineStatusResponse.Canceled]? = nil,
            retried: [Mixpanel.Export.PipelineStatusResponse.Retried]? = nil,
            succeeded: [Mixpanel.Export.PipelineStatusResponse.Succeeded]? = nil
        ) {
            self.canceled = canceled
            self.retried = retried
            self.succeeded = succeeded
        }
    }
}

extension Mixpanel.Export.PipelineStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Canceled: Hashable, Sendable, JSON.Coded {
        public var projectId: Double?
        public var name: String?
        public var state: String?
        public var lastFinish: String?
        public var runAt: String?
        public var fromDate: String?
        public var toDate: String?

        public init(projectId: Double? = nil, name: String? = nil, state: String? = nil, lastFinish: String? = nil, runAt: String? = nil, fromDate: String? = nil, toDate: String? = nil) {
            self.projectId = projectId
            self.name = name
            self.state = state
            self.lastFinish = lastFinish
            self.runAt = runAt
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}

extension Mixpanel.Export.PipelineStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retried: Hashable, Sendable, JSON.Coded {
        public var projectId: Double?
        public var name: String?
        public var state: String?
        public var lastFinish: String?
        public var runAt: String?
        public var fromDate: String?
        public var toDate: String?

        public init(projectId: Double? = nil, name: String? = nil, state: String? = nil, lastFinish: String? = nil, runAt: String? = nil, fromDate: String? = nil, toDate: String? = nil) {
            self.projectId = projectId
            self.name = name
            self.state = state
            self.lastFinish = lastFinish
            self.runAt = runAt
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}

extension Mixpanel.Export.PipelineStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public var projectId: Double?
        public var name: String?
        public var state: String?
        public var lastFinish: String?
        public var runAt: String?
        public var fromDate: String?
        public var toDate: String?

        public init(projectId: Double? = nil, name: String? = nil, state: String? = nil, lastFinish: String? = nil, runAt: String? = nil, fromDate: String? = nil, toDate: String? = nil) {
            self.projectId = projectId
            self.name = name
            self.state = state
            self.lastFinish = lastFinish
            self.runAt = runAt
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
