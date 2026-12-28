extension Mixpanel {
    @frozen public enum Service: Hashable, Sendable {
        case application(Mixpanel.Region)
        case ingestion(Mixpanel.Region)
        case export(Mixpanel.Region)
    }
}
