public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobCreated: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var results: Mixpanel.JobCreated.Results

        public init(status: String, results: Mixpanel.JobCreated.Results) {
            self.status = status
            self.results = results
        }
    }
}

extension Mixpanel.JobCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var taskId: String?

        public init(taskId: String? = nil) {
            self.taskId = taskId
        }
    }
}
