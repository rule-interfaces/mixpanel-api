public import JSON
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuntimeEventRule: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public let timeWindow: Mixpanel.RuntimeEventRule.TimeWindow
        public var duration: Mixpanel.RuntimeEventRule.Duration?
        public var propertyFilters: JSON?

        public init(eventName: String, duration: Mixpanel.RuntimeEventRule.Duration? = nil, propertyFilters: JSON? = nil) {
            self.eventName = eventName
            self.duration = duration
            self.propertyFilters = propertyFilters
            self.timeWindow = .whileFlagEnabled
        }

        private init(eventName: String, timeWindow: Mixpanel.RuntimeEventRule.TimeWindow, duration: Mixpanel.RuntimeEventRule.Duration?, propertyFilters: JSON?) {
            self.eventName = eventName
            self.timeWindow = timeWindow
            self.duration = duration
            self.propertyFilters = propertyFilters
        }
    }
}

extension Mixpanel.RuntimeEventRule.TimeWindow {
    public var description: String { rawValue }
}

extension Mixpanel.RuntimeEventRule.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_of_session": .endOfSession
            case "indefinitely": .indefinitely
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endOfSession: "end_of_session"
        case .indefinitely: "indefinitely"
        case .other(let value): value
        }
    }
}

extension Mixpanel.RuntimeEventRule {
    public enum TimeWindow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whileFlagEnabled = "while_flag_enabled"
    }
}

extension Mixpanel.RuntimeEventRule {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfSession
        case indefinitely
        case other(String)
    }
}
