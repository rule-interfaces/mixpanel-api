public import Mixpanel_Query

extension Mixpanel.Query.API {
    public enum Laws {}
}

extension Mixpanel.Query.API.Laws {
    public static func reads(_ call: Mixpanel.Query.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mixpanel.Query.API.router)
    }
}
