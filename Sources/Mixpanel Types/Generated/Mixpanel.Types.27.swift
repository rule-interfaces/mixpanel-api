public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mixpanel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceAccountResponse: Hashable, Sendable, JSON.Coded {
        public var results: Mixpanel.CreateServiceAccountResponse.Results?
        public var status: String?

        public init(results: Mixpanel.CreateServiceAccountResponse.Results? = nil, status: String? = nil) {
            self.results = results
            self.status = status
        }
    }
}

extension Mixpanel.CreateServiceAccountResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var id: Int64?
        public var username: String?
        public var lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Int64?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var user: Int64?

        public init(
            token: String? = nil,
            id: Int64? = nil,
            username: String? = nil,
            lastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Int64? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            user: Int64? = nil
        ) {
            self.token = token
            self.id = id
            self.username = username
            self.lastUsed = lastUsed
            self.expires = expires
            self.creator = creator
            self.created = created
            self.user = user
        }
    }
}
