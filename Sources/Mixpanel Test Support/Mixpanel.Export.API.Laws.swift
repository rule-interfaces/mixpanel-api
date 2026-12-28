public import Mixpanel_Export

extension Mixpanel.Export.API {
    public enum Laws {}
}

extension Mixpanel.Export.API.Laws {
    public static func reads(_ call: Mixpanel.Export.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mixpanel.Export.API.router)
    }
}
