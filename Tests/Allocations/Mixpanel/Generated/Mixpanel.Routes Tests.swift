#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mixpanel
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MixpanelContracts.API.Projects.Annotations.Tags.List.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Tags.List.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.Tags.Create.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Tags.Create.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.List.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.List.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.Create.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Create.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.Get.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Get.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.Update.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Update.route) }
            Self.record("MixpanelContracts.API.Projects.Annotations.Delete.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Annotations.Delete.route) }
            Self.record("MixpanelContracts.API.Projects.Workspaces.FeatureFlags.List.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.List.route) }
            Self.record("MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Create.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Create.route) }
            Self.record("MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Get.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Get.route) }
            Self.record("MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Replace.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Replace.route)
            }
            Self.record("MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Delete.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Delete.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.ListProjectId.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Schemas.ListProjectId.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.Create.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Schemas.Create.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.DeleteProjectId.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Schemas.DeleteProjectId.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.ListProjectIdEntityType.route", expected: 3) {
                Benchmark.consume(MixpanelContracts.API.Projects.Schemas.ListProjectIdEntityType.route)
            }
            Self.record("MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeQuery.route", expected: 3) {
                Benchmark.consume(MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeQuery.route)
            }
            Self.record("MixpanelContracts.API.Projects.Schemas.Get.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Schemas.Get.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.Update.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.Schemas.Update.route) }
            Self.record("MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeName.route", expected: 3) {
                Benchmark.consume(MixpanelContracts.API.Projects.Schemas.DeleteProjectIdEntityTypeName.route)
            }
            Self.record("MixpanelContracts.API.Projects.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Projects.ServiceAccounts.List.route) }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Create.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Create.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Create.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Create.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Create.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Create.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Create.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Create.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Run.route", expected: 5) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Run.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.History.List.route", expected: 5) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.History.List.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.List.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.List.route) }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.Get.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.Get.route) }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.Update.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.Update.route)
            }
            Self.record("MixpanelContracts.API.Projects.WarehouseSources.Imports.Delete.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Projects.WarehouseSources.Imports.Delete.route)
            }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Archive.Create.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Archive.Create.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Archive.Delete.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Archive.Delete.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Decide.Update.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Decide.Update.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Run.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Run.route)
            }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Launch.Run.route", expected: 4) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Launch.Run.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.List.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.List.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Create.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Create.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Get.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Get.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Update.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Update.route) }
            Self.record("MixpanelContracts.API.Workspaces.Experiments.Delete.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Workspaces.Experiments.Delete.route) }
            Self.record("MixpanelContracts.API.DataRetrievals.V3.Create.route", expected: 2) { Benchmark.consume(MixpanelContracts.API.DataRetrievals.V3.Create.route) }
            Self.record("MixpanelContracts.API.DataRetrievals.V3.Get.route", expected: 2) { Benchmark.consume(MixpanelContracts.API.DataRetrievals.V3.Get.route) }
            Self.record("MixpanelContracts.API.DataDeletions.V3.Create.route", expected: 2) { Benchmark.consume(MixpanelContracts.API.DataDeletions.V3.Create.route) }
            Self.record("MixpanelContracts.API.DataDeletions.V3.Get.route", expected: 2) { Benchmark.consume(MixpanelContracts.API.DataDeletions.V3.Get.route) }
            Self.record("MixpanelContracts.API.DataDeletions.V3.Delete.route", expected: 2) { Benchmark.consume(MixpanelContracts.API.DataDeletions.V3.Delete.route) }
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Create.route", expected: 4) {
                Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Create.route)
            }
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Create.route", expected: 5) {
                Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Create.route)
            }
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.List.route) }
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.Get.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.Get.route) }
            Self.record("MixpanelContracts.API.Organizations.ServiceAccounts.Delete.route", expected: 3) { Benchmark.consume(MixpanelContracts.API.Organizations.ServiceAccounts.Delete.route) }
        }
    }
#endif
