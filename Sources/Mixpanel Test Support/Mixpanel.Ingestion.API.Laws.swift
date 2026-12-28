public import Mixpanel_Ingestion

extension Mixpanel.Ingestion.API {
    public enum Laws {}
}

extension Mixpanel.Ingestion.API.Laws {
    public static func reads(_ call: Mixpanel.Ingestion.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Mixpanel.Ingestion.API.router)
    }
}
