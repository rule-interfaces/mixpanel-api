public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MixpanelExportContracts.API.Nessie {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipeline: Pipeline.Interface, Sendable {
        public protocol Interface {
            var jobs: MixpanelExportContracts.API.Nessie.Pipeline.Jobs { get }
            var create: MixpanelExportContracts.API.Nessie.Pipeline.Create { get }
            var edit: MixpanelExportContracts.API.Nessie.Pipeline.Edit { get }
            var cancel: MixpanelExportContracts.API.Nessie.Pipeline.Cancel { get }
            var pause: MixpanelExportContracts.API.Nessie.Pipeline.Pause { get }
            var resume: MixpanelExportContracts.API.Nessie.Pipeline.Resume { get }
            var status: MixpanelExportContracts.API.Nessie.Pipeline.Status { get }
            var timeline: MixpanelExportContracts.API.Nessie.Pipeline.Timeline { get }
        }
    }
}

extension MixpanelExportContracts.API.Nessie.Pipeline: HTTP.Interface {}
