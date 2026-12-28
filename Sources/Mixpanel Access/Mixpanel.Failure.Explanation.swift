import Coder_Macros
public import JSON
public import JSON_Macros

extension Mixpanel.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: String?

        public init(error: String? = nil) {
            self.error = error
        }
    }
}
