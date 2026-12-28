#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mixpanel_Ingestion
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MixpanelIngestionContracts.API.Import.Create.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Import.Create.route) }
            Self.record("MixpanelIngestionContracts.API.Import.Merge.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Import.Merge.route) }
            Self.record("MixpanelIngestionContracts.API.Track.Create.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Track.Create.route) }
            Self.record("MixpanelIngestionContracts.API.Track.CreateIdentity.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Track.CreateIdentity.route) }
            Self.record("MixpanelIngestionContracts.API.Track.CreateAlias.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Track.CreateAlias.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Set.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Set.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.SetOnce.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.SetOnce.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Add.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Add.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Union.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Union.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Append.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Append.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Remove.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Remove.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Unset.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Unset.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Batch.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Batch.route) }
            Self.record("MixpanelIngestionContracts.API.Engage.Delete.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Engage.Delete.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Set.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Set.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.SetOnce.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.SetOnce.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Unset.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Unset.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Remove.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Remove.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Union.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Union.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Batch.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Batch.route) }
            Self.record("MixpanelIngestionContracts.API.Groups.Delete.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Groups.Delete.route) }
            Self.record("MixpanelIngestionContracts.API.LookupTables.List.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.LookupTables.List.route) }
            Self.record("MixpanelIngestionContracts.API.LookupTables.Replace.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.LookupTables.Replace.route) }
            Self.record("MixpanelIngestionContracts.API.Flags.Definitions.Get.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Flags.Definitions.Get.route) }
            Self.record("MixpanelIngestionContracts.API.Flags.Get.route", expected: 2) { Benchmark.consume(MixpanelIngestionContracts.API.Flags.Get.route) }
        }
    }
#endif
