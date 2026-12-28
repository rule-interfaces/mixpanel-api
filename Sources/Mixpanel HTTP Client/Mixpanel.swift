#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Mixpanel_Access

    extension Mixpanel {
        public static func origin(of service: Mixpanel.Service) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(authority(of: service))")
        }

        private static func authority(of service: Mixpanel.Service) -> String {
            switch service {
            case .application(.us): "mixpanel.com"
            case .application(.europe): "eu.mixpanel.com"
            case .application(.india): "in.mixpanel.com"
            case .ingestion(.us): "api.mixpanel.com"
            case .ingestion(.europe): "api-eu.mixpanel.com"
            case .ingestion(.india): "api-in.mixpanel.com"
            case .export(.us): "data.mixpanel.com"
            case .export(.europe): "data-eu.mixpanel.com"
            case .export(.india): "data-in.mixpanel.com"
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            account: Mixpanel.Account,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try basic(at: origin, userID: account.user.description, password: account.secret.description, over: client)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            secret: Mixpanel.Secret,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try basic(at: origin, userID: secret.description, password: "", over: client)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Mixpanel.OAuth.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: token.description)
        }

        private static func basic(
            at origin: IETF.RFC.`3986`.URI,
            userID: String,
            password: String,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let credentials: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                credentials = try IETF.RFC.`7617`.Basic(userID: userID, password: password)
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
            return try client.origin(origin).basic(credentials)
        }
    }
#endif
