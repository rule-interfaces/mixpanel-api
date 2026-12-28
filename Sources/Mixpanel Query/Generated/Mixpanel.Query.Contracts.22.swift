public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelQueryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var insights: MixpanelQueryContracts.API.Insights { get }
            var funnels: MixpanelQueryContracts.API.Funnels { get }
            var retention: MixpanelQueryContracts.API.Retention { get }
            var segmentation: MixpanelQueryContracts.API.Segmentation { get }
            var stream: MixpanelQueryContracts.API.Stream { get }
            var cohorts: MixpanelQueryContracts.API.Cohorts { get }
            var engage: MixpanelQueryContracts.API.Engage { get }
            var events: MixpanelQueryContracts.API.Events { get }
            var jql: MixpanelQueryContracts.API.Jql { get }
        }
    }
}

extension MixpanelQueryContracts.API: HTTP.Interface {}
