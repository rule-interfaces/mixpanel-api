extension Mixpanel {
    @frozen public struct Account: Hashable, Sendable {
        public let user: Mixpanel.User
        public let secret: Mixpanel.Secret

        public init(user: Mixpanel.User, secret: Mixpanel.Secret) {
            self.user = user
            self.secret = secret
        }
    }
}
