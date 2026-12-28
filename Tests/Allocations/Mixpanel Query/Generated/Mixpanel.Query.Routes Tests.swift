#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mixpanel_Query
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MixpanelQueryContracts.API.Insights.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Insights.Get.route) }
            Self.record("MixpanelQueryContracts.API.Funnels.List.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Funnels.List.Get.route) }
            Self.record("MixpanelQueryContracts.API.Funnels.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Funnels.Get.route) }
            Self.record("MixpanelQueryContracts.API.Retention.Addiction.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Retention.Addiction.Get.route) }
            Self.record("MixpanelQueryContracts.API.Retention.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Retention.Get.route) }
            Self.record("MixpanelQueryContracts.API.Segmentation.Numeric.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Segmentation.Numeric.Get.route) }
            Self.record("MixpanelQueryContracts.API.Segmentation.Sum.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Segmentation.Sum.Get.route) }
            Self.record("MixpanelQueryContracts.API.Segmentation.Average.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Segmentation.Average.Get.route) }
            Self.record("MixpanelQueryContracts.API.Segmentation.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Segmentation.Get.route) }
            Self.record("MixpanelQueryContracts.API.Stream.Query.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Stream.Query.Get.route) }
            Self.record("MixpanelQueryContracts.API.Cohorts.List.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Cohorts.List.Get.route) }
            Self.record("MixpanelQueryContracts.API.Engage.Query.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Engage.Query.route) }
            Self.record("MixpanelQueryContracts.API.Events.Top.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Top.Get.route) }
            Self.record("MixpanelQueryContracts.API.Events.Names.List.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Names.List.route) }
            Self.record("MixpanelQueryContracts.API.Events.Properties.Top.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Properties.Top.Get.route) }
            Self.record("MixpanelQueryContracts.API.Events.Properties.Values.List.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Properties.Values.List.route) }
            Self.record("MixpanelQueryContracts.API.Events.Properties.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Properties.Get.route) }
            Self.record("MixpanelQueryContracts.API.Events.Get.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Events.Get.route) }
            Self.record("MixpanelQueryContracts.API.Jql.Query.route", expected: 2) { Benchmark.consume(MixpanelQueryContracts.API.Jql.Query.route) }
        }
    }
#endif
