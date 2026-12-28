#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mixpanel_Export
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MixpanelExportContracts.API.Export.Get.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Export.Get.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Jobs.List.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Jobs.List.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Create.Create.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Create.Create.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Edit.Create.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Edit.Create.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Create.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Create.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Pause.Create.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Pause.Create.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Resume.Create.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Resume.Create.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Status.Get.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Status.Get.route) }
            Self.record("MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Get.route", expected: 2) { Benchmark.consume(MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Get.route) }
        }
    }
#endif
