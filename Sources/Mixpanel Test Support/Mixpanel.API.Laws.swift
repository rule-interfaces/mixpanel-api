public import Mixpanel

extension Mixpanel.API {
    public enum Laws {}
}

extension Mixpanel.API.Laws {
    public static func reads(_ call: Mixpanel.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mixpanel.API.router)
    }
}
