# mixpanel-api

An unofficial interface for the Mixpanel API. Not affiliated with or endorsed by Mixpanel.

Unofficial Swift interface for Mixpanel's API, written from Mixpanel's own OpenAPI descriptions.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/mixpanel-api", branch: "main")`
- `.product(name: "Mixpanel", package: "mixpanel-api")`
- `.product(name: "Mixpanel Ingestion", package: "mixpanel-api")`
- `.product(name: "Mixpanel Query", package: "mixpanel-api")`
- `.product(name: "Mixpanel Export", package: "mixpanel-api")`
- `.product(name: "Mixpanel HTTP Client", package: "mixpanel-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Mixpanel Test Support", package: "mixpanel-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Mixpanel` (library)
- `Mixpanel Ingestion` (library)
- `Mixpanel Query` (library)
- `Mixpanel Export` (library)
- `Mixpanel HTTP Client` (library)
- `Mixpanel Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Mixpanel

- `Mixpanel.API` (typealias)
- `Mixpanel.Path` (struct)
- `Mixpanel.Path.DataDeletions` (struct)
- `Mixpanel.Path.DataDeletions.Tracking` (struct)
- `Mixpanel.Path.DataDeletions.V3` (struct)
- `Mixpanel.Path.DataRetrievals` (struct)
- `Mixpanel.Path.DataRetrievals.Tracking` (struct)
- `Mixpanel.Path.DataRetrievals.V3` (struct)
- `Mixpanel.Path.Organization` (struct)
- `Mixpanel.Path.Organization.ServiceAccount` (struct)
- `Mixpanel.Path.Organization.ServiceAccounts` (struct)
- `Mixpanel.Path.Organization.ServiceAccounts.AddToProject` (struct)
- `Mixpanel.Path.Organization.ServiceAccounts.RemoveFromProject` (struct)
- `Mixpanel.Path.Organizations` (struct)
- `Mixpanel.Path.Project` (struct)
- `Mixpanel.Path.Project.Annotation` (struct)
- `Mixpanel.Path.Project.Annotations` (struct)
- `Mixpanel.Path.Project.Annotations.Tags` (struct)
- `Mixpanel.Path.Project.Entity` (struct)
- `Mixpanel.Path.Project.Schema` (struct)
- `Mixpanel.Path.Project.Schemas` (struct)
- `Mixpanel.Path.Project.ServiceAccounts` (struct)
- `Mixpanel.Path.Project.WarehouseSources` (struct)
- `Mixpanel.Path.Project.WarehouseSources.Imports` (struct)
- `Mixpanel.Path.Project.WarehouseSources.Imports.EventStream` (struct)
- `Mixpanel.Path.Project.WarehouseSources.Imports.Groups` (struct)
- `Mixpanel.Path.Project.WarehouseSources.Imports.LookupTable` (struct)
- `Mixpanel.Path.Project.WarehouseSources.Imports.People` (struct)
- `Mixpanel.Path.Project.WarehouseSources.WarehouseImport` (struct)
- `Mixpanel.Path.Project.WarehouseSources.WarehouseImport.History` (struct)
- `Mixpanel.Path.Project.WarehouseSources.WarehouseImport.ManualSync` (struct)
- `Mixpanel.Path.Project.Workspace` (struct)
- `Mixpanel.Path.Project.Workspace.FeatureFlags` (struct)
- `Mixpanel.Path.Project.Workspace.Flag` (struct)
- `Mixpanel.Path.Project.Workspaces` (struct)
- `Mixpanel.Path.Projects` (struct)
- `Mixpanel.Path.Workspace` (struct)
- `Mixpanel.Path.Workspace.Experiment` (struct)
- `Mixpanel.Path.Workspace.Experiment.Archive` (struct)
- `Mixpanel.Path.Workspace.Experiment.Decide` (struct)
- `Mixpanel.Path.Workspace.Experiment.ForceConclude` (struct)
- `Mixpanel.Path.Workspace.Experiment.Launch` (struct)
- `Mixpanel.Path.Workspace.Experiments` (struct)
- `Mixpanel.Path.Workspaces` (struct)
- `MixpanelContracts` (enum)
- `MixpanelContracts.API` (struct)
- `MixpanelContracts.API.DataDeletions` (struct)
- `MixpanelContracts.API.DataDeletions.Interface` (protocol)
- `MixpanelContracts.API.DataDeletions.V3` (struct)
- `MixpanelContracts.API.DataDeletions.V3.Interface` (protocol)
- `MixpanelContracts.API.DataDeletions.V3.Request` (enum)
- `MixpanelContracts.API.DataDeletions.V3.Request.Create` (struct)
- `MixpanelContracts.API.DataDeletions.V3.Request.CreateQuery` (struct)
- `MixpanelContracts.API.DataDeletions.V3.Request.DeleteQuery` (struct)
- `MixpanelContracts.API.DataDeletions.V3.Request.GetQuery` (struct)
- `MixpanelContracts.API.DataRetrievals` (struct)
- `MixpanelContracts.API.DataRetrievals.Interface` (protocol)
- `MixpanelContracts.API.DataRetrievals.V3` (struct)
- `MixpanelContracts.API.DataRetrievals.V3.Interface` (protocol)
- `MixpanelContracts.API.DataRetrievals.V3.Request` (enum)
- `MixpanelContracts.API.DataRetrievals.V3.Request.Create` (struct)
- `MixpanelContracts.API.DataRetrievals.V3.Request.CreateQuery` (struct)
- `MixpanelContracts.API.DataRetrievals.V3.Request.GetQuery` (struct)
- `MixpanelContracts.API.Interface` (protocol)
- `MixpanelContracts.API.Organizations` (struct)
- `MixpanelContracts.API.Organizations.Interface` (protocol)
- `MixpanelContracts.API.Organizations.ServiceAccounts` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Interface` (protocol)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Reply` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Reply.Create` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject.Request.Create.Projects.Role` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Interface` (protocol)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Interface` (protocol)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Reply` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Reply.Create` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject.Request.Create.Projects` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Request` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects` (struct)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Projects.Role` (enum)
- `MixpanelContracts.API.Organizations.ServiceAccounts.Request.Create.Role` (enum)
- `MixpanelContracts.API.Projects` (struct)
- `MixpanelContracts.API.Projects.Annotations` (struct)
- `MixpanelContracts.API.Projects.Annotations.Interface` (protocol)
- `MixpanelContracts.API.Projects.Annotations.Request` (enum)
- `MixpanelContracts.API.Projects.Annotations.Request.Create` (struct)
- `MixpanelContracts.API.Projects.Annotations.Request.ListQuery` (struct)
- `MixpanelContracts.API.Projects.Annotations.Request.Update` (struct)
- `MixpanelContracts.API.Projects.Annotations.Tags` (struct)
- `MixpanelContracts.API.Projects.Annotations.Tags.Interface` (protocol)
- `MixpanelContracts.API.Projects.Annotations.Tags.Request` (enum)
- `MixpanelContracts.API.Projects.Annotations.Tags.Request.Create` (struct)
- `MixpanelContracts.API.Projects.Interface` (protocol)
- `MixpanelContracts.API.Projects.Schemas` (struct)
- `MixpanelContracts.API.Projects.Schemas.Interface` (protocol)
- `MixpanelContracts.API.Projects.Schemas.Request` (enum)
- `MixpanelContracts.API.Projects.Schemas.Request.Create` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.DeleteProjectIdEntityTypeQuery` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.ListProjectIdEntityTypeQuery` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Metadata.ComMixpanel` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Properties` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.Metadata.ComMixpanel` (struct)
- `MixpanelContracts.API.Projects.Schemas.Request.Update.Properties.TypeValue` (enum)
- `MixpanelContracts.API.Projects.ServiceAccounts` (struct)
- `MixpanelContracts.API.Projects.ServiceAccounts.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Reply.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.ImportType` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream.Request.Create.SyncMode` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Reply.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.ImportType` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups.Request.Create.SyncMode` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.History` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.History.Reply.List` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Reply.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.ImportType` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.MixpanelProperty.ResourceType` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable.Request.Create.SyncMode` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync.Reply.Run.Results` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Interface` (protocol)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Reply.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.ImportType` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.People.Request.Create.SyncMode` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Delete` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Get` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.List` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Reply.Update` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Request` (enum)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Delete` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Imports.Request.Update` (struct)
- `MixpanelContracts.API.Projects.WarehouseSources.Interface` (protocol)
- `MixpanelContracts.API.Projects.Workspaces` (struct)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags` (struct)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Interface` (protocol)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create` (struct)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.DataGroupId` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.ServingMethod` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Create.Status` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery` (struct)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.ListQuery.IncludeArchived` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace` (struct)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.DataGroupId` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.ServingMethod` (enum)
- `MixpanelContracts.API.Projects.Workspaces.FeatureFlags.Request.Replace.Status` (enum)
- `MixpanelContracts.API.Projects.Workspaces.Interface` (protocol)
- `MixpanelContracts.API.Workspaces` (struct)
- `MixpanelContracts.API.Workspaces.Experiments` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Archive` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Archive.Interface` (protocol)
- `MixpanelContracts.API.Workspaces.Experiments.Decide` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Decide.Interface` (protocol)
- `MixpanelContracts.API.Workspaces.Experiments.Decide.Request` (enum)
- `MixpanelContracts.API.Workspaces.Experiments.Decide.Request.Update` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.ForceConclude` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Interface` (protocol)
- `MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request` (enum)
- `MixpanelContracts.API.Workspaces.Experiments.ForceConclude.Request.Run` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Interface` (protocol)
- `MixpanelContracts.API.Workspaces.Experiments.Launch` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Launch.Interface` (protocol)
- `MixpanelContracts.API.Workspaces.Experiments.Request` (enum)
- `MixpanelContracts.API.Workspaces.Experiments.Request.Create` (struct)
- `MixpanelContracts.API.Workspaces.Experiments.Request.Update` (struct)
- `MixpanelContracts.API.Workspaces.Interface` (protocol)

### Mixpanel_Access

- `Mixpanel` (enum)
- `Mixpanel.Account` (struct)
- `Mixpanel.Failure` (enum)
- `Mixpanel.Failure.Explanation` (struct)
- `Mixpanel.Failure.Refusal` (struct)
- `Mixpanel.Failure.Refusal.Body` (typealias)
- `Mixpanel.Failure.Refusal.Buffer` (typealias)
- `Mixpanel.Failure.Refusal.Failure` (typealias)
- `Mixpanel.Failure.Refusal.Input` (typealias)
- `Mixpanel.Failure.Refusal.Output` (typealias)
- `Mixpanel.OAuth` (enum)
- `Mixpanel.OAuth.Token` (struct)
- `Mixpanel.Region` (enum)
- `Mixpanel.Secret` (struct)
- `Mixpanel.Service` (enum)
- `Mixpanel.User` (struct)

### Mixpanel_Export

- `Mixpanel.Export.API` (typealias)
- `Mixpanel.Export.Path` (struct)
- `Mixpanel.Export.Path.Export` (struct)
- `Mixpanel.Export.Path.Nessie` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Cancel` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Create` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Edit` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Jobs` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Pause` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Resume` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Status` (struct)
- `Mixpanel.Export.Path.Nessie.Pipeline.Timeline` (struct)
- `MixpanelExportContracts` (enum)
- `MixpanelExportContracts.API` (struct)
- `MixpanelExportContracts.API.Export` (struct)
- `MixpanelExportContracts.API.Export.Get.Part` (typealias)
- `MixpanelExportContracts.API.Export.Interface` (protocol)
- `MixpanelExportContracts.API.Export.Request` (enum)
- `MixpanelExportContracts.API.Export.Request.GetQuery` (struct)
- `MixpanelExportContracts.API.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie` (struct)
- `MixpanelExportContracts.API.Nessie.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Cancel` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Cancel.Request.Create` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Create` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Create.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Edit` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Edit.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Jobs` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Jobs.Request.ListQuery` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Pause` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Pause.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Pause.Request.Create` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Resume` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Resume.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Resume.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Resume.Request.Create` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Status` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Status.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Status.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Status.Request.GetQuery` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Timeline` (struct)
- `MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Interface` (protocol)
- `MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request` (enum)
- `MixpanelExportContracts.API.Nessie.Pipeline.Timeline.Request.GetQuery` (struct)

### Mixpanel_Export_Types

- `Mixpanel.Export` (enum)
- `Mixpanel.Export.ExportedEvent` (struct)
- `Mixpanel.Export.Failure` (typealias)
- `Mixpanel.Export.PipelineStatusResponse` (struct)
- `Mixpanel.Export.PipelineStatusResponse.Canceled` (struct)
- `Mixpanel.Export.PipelineStatusResponse.Retried` (struct)
- `Mixpanel.Export.PipelineStatusResponse.Succeeded` (struct)

### Mixpanel_Ingestion

- `Mixpanel.Ingestion.API` (typealias)
- `Mixpanel.Ingestion.Path` (struct)
- `Mixpanel.Ingestion.Path.Engage` (struct)
- `Mixpanel.Ingestion.Path.Flags` (struct)
- `Mixpanel.Ingestion.Path.Flags.Definitions` (struct)
- `Mixpanel.Ingestion.Path.Groups` (struct)
- `Mixpanel.Ingestion.Path.Import` (struct)
- `Mixpanel.Ingestion.Path.LookupTables` (struct)
- `Mixpanel.Ingestion.Path.LookupTables.Item` (struct)
- `Mixpanel.Ingestion.Path.Track` (struct)
- `MixpanelIngestionContracts` (enum)
- `MixpanelIngestionContracts.API` (struct)
- `MixpanelIngestionContracts.API.Engage` (struct)
- `MixpanelIngestionContracts.API.Engage.Interface` (protocol)
- `MixpanelIngestionContracts.API.Engage.Request` (enum)
- `MixpanelIngestionContracts.API.Engage.Request.AddBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.AddQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.AppendBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.AppendQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.BatchQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.DeleteBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.DeleteQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.RemoveBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.RemoveQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.SetBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.SetOnceBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.SetOnceQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.SetQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.UnionBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.UnionBody.Union` (enum)
- `MixpanelIngestionContracts.API.Engage.Request.UnionQuery` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.UnsetBody` (struct)
- `MixpanelIngestionContracts.API.Engage.Request.UnsetQuery` (struct)
- `MixpanelIngestionContracts.API.Flags` (struct)
- `MixpanelIngestionContracts.API.Flags.Definitions` (struct)
- `MixpanelIngestionContracts.API.Flags.Definitions.Interface` (protocol)
- `MixpanelIngestionContracts.API.Flags.Definitions.Request` (enum)
- `MixpanelIngestionContracts.API.Flags.Definitions.Request.GetQuery` (struct)
- `MixpanelIngestionContracts.API.Flags.Interface` (protocol)
- `MixpanelIngestionContracts.API.Flags.Request` (enum)
- `MixpanelIngestionContracts.API.Flags.Request.GetQuery` (struct)
- `MixpanelIngestionContracts.API.Groups` (struct)
- `MixpanelIngestionContracts.API.Groups.Interface` (protocol)
- `MixpanelIngestionContracts.API.Groups.Request` (enum)
- `MixpanelIngestionContracts.API.Groups.Request.BatchQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.DeleteBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.DeleteQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.RemoveBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.RemoveQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.SetBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.SetOnceBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.SetOnceQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.SetQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.UnionBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.UnionBody.Union` (enum)
- `MixpanelIngestionContracts.API.Groups.Request.UnionQuery` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.UnsetBody` (struct)
- `MixpanelIngestionContracts.API.Groups.Request.UnsetQuery` (struct)
- `MixpanelIngestionContracts.API.Import` (struct)
- `MixpanelIngestionContracts.API.Import.Interface` (protocol)
- `MixpanelIngestionContracts.API.Import.Reply` (enum)
- `MixpanelIngestionContracts.API.Import.Reply.Create` (struct)
- `MixpanelIngestionContracts.API.Import.Reply.Merge` (struct)
- `MixpanelIngestionContracts.API.Import.Request` (enum)
- `MixpanelIngestionContracts.API.Import.Request.CreateBody` (struct)
- `MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties` (struct)
- `MixpanelIngestionContracts.API.Import.Request.CreateBody.Properties.Time` (enum)
- `MixpanelIngestionContracts.API.Import.Request.CreateQuery` (struct)
- `MixpanelIngestionContracts.API.Import.Request.CreateQuery.Strict` (enum)
- `MixpanelIngestionContracts.API.Import.Request.MergeBody` (struct)
- `MixpanelIngestionContracts.API.Import.Request.MergeBody.Properties` (struct)
- `MixpanelIngestionContracts.API.Import.Request.MergeQuery` (struct)
- `MixpanelIngestionContracts.API.Import.Request.MergeQuery.Strict` (enum)
- `MixpanelIngestionContracts.API.Interface` (protocol)
- `MixpanelIngestionContracts.API.LookupTables` (struct)
- `MixpanelIngestionContracts.API.LookupTables.Interface` (protocol)
- `MixpanelIngestionContracts.API.LookupTables.Reply` (enum)
- `MixpanelIngestionContracts.API.LookupTables.Reply.List` (struct)
- `MixpanelIngestionContracts.API.LookupTables.Reply.List.Results` (struct)
- `MixpanelIngestionContracts.API.LookupTables.Reply.Replace` (struct)
- `MixpanelIngestionContracts.API.LookupTables.Request` (enum)
- `MixpanelIngestionContracts.API.LookupTables.Request.ListQuery` (struct)
- `MixpanelIngestionContracts.API.LookupTables.Request.ReplaceQuery` (struct)
- `MixpanelIngestionContracts.API.Track` (struct)
- `MixpanelIngestionContracts.API.Track.Interface` (protocol)
- `MixpanelIngestionContracts.API.Track.Request` (enum)
- `MixpanelIngestionContracts.API.Track.Request.CreateAlias` (struct)
- `MixpanelIngestionContracts.API.Track.Request.CreateBody` (struct)
- `MixpanelIngestionContracts.API.Track.Request.CreateBody.Properties` (struct)
- `MixpanelIngestionContracts.API.Track.Request.CreateIdentity` (struct)
- `MixpanelIngestionContracts.API.Track.Request.CreateQuery` (struct)

### Mixpanel_Ingestion_Types

- `Mixpanel.Ingestion` (enum)
- `Mixpanel.Ingestion.Alternatives` (struct)
- `Mixpanel.Ingestion.Alternatives.Buffer` (typealias)
- `Mixpanel.Ingestion.Alternatives.Failure` (typealias)
- `Mixpanel.Ingestion.Alternatives.Input` (typealias)
- `Mixpanel.Ingestion.EvaluateFlagsResponse` (struct)
- `Mixpanel.Ingestion.ExperimentationFlagMetadata` (struct)
- `Mixpanel.Ingestion.ExperimentationFlagMetadata.Status` (enum)
- `Mixpanel.Ingestion.Failure` (typealias)
- `Mixpanel.Ingestion.FlagDefinitionsResponse` (struct)
- `Mixpanel.Ingestion.Rollout` (struct)
- `Mixpanel.Ingestion.RuleSet` (struct)
- `Mixpanel.Ingestion.SelectedVariant` (struct)
- `Mixpanel.Ingestion.SelectedVariant.VariantValue` (enum)
- `Mixpanel.Ingestion.TestUsers` (struct)
- `Mixpanel.Ingestion.Variant` (struct)
- `Mixpanel.Ingestion.Variant.Value` (enum)
- `Mixpanel.Ingestion.VariantOverride` (struct)

### Mixpanel_Query

- `Mixpanel.Query.API` (typealias)
- `Mixpanel.Query.Path` (struct)
- `Mixpanel.Query.Path.Cohorts` (struct)
- `Mixpanel.Query.Path.Cohorts.List` (struct)
- `Mixpanel.Query.Path.Engage` (struct)
- `Mixpanel.Query.Path.Events` (struct)
- `Mixpanel.Query.Path.Events.Names` (struct)
- `Mixpanel.Query.Path.Events.Properties` (struct)
- `Mixpanel.Query.Path.Events.Properties.Top` (struct)
- `Mixpanel.Query.Path.Events.Properties.Values` (struct)
- `Mixpanel.Query.Path.Events.Top` (struct)
- `Mixpanel.Query.Path.Funnels` (struct)
- `Mixpanel.Query.Path.Funnels.List` (struct)
- `Mixpanel.Query.Path.Insights` (struct)
- `Mixpanel.Query.Path.Jql` (struct)
- `Mixpanel.Query.Path.Retention` (struct)
- `Mixpanel.Query.Path.Retention.Addiction` (struct)
- `Mixpanel.Query.Path.Segmentation` (struct)
- `Mixpanel.Query.Path.Segmentation.Average` (struct)
- `Mixpanel.Query.Path.Segmentation.Numeric` (struct)
- `Mixpanel.Query.Path.Segmentation.Sum` (struct)
- `Mixpanel.Query.Path.Stream` (struct)
- `Mixpanel.Query.Path.Stream.Query` (struct)
- `MixpanelQueryContracts` (enum)
- `MixpanelQueryContracts.API` (struct)
- `MixpanelQueryContracts.API.Cohorts` (struct)
- `MixpanelQueryContracts.API.Cohorts.Interface` (protocol)
- `MixpanelQueryContracts.API.Cohorts.List` (struct)
- `MixpanelQueryContracts.API.Cohorts.List.Interface` (protocol)
- `MixpanelQueryContracts.API.Cohorts.List.Reply` (enum)
- `MixpanelQueryContracts.API.Cohorts.List.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Cohorts.List.Request` (enum)
- `MixpanelQueryContracts.API.Cohorts.List.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Engage` (struct)
- `MixpanelQueryContracts.API.Engage.Interface` (protocol)
- `MixpanelQueryContracts.API.Engage.Reply` (enum)
- `MixpanelQueryContracts.API.Engage.Reply.Query` (struct)
- `MixpanelQueryContracts.API.Engage.Reply.Query.Results` (struct)
- `MixpanelQueryContracts.API.Engage.Request` (enum)
- `MixpanelQueryContracts.API.Engage.Request.Query` (struct)
- `MixpanelQueryContracts.API.Engage.Request.Query2` (struct)
- `MixpanelQueryContracts.API.Events` (struct)
- `MixpanelQueryContracts.API.Events.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Names` (struct)
- `MixpanelQueryContracts.API.Events.Names.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Names.Request` (enum)
- `MixpanelQueryContracts.API.Events.Names.Request.ListQuery` (struct)
- `MixpanelQueryContracts.API.Events.Names.Request.ListQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Events.Properties` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Properties.Reply` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Reply.Get.Data` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Request` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Format` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Top` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Top.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Properties.Top.Reply` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Top.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Top.Request` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Top.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Values` (struct)
- `MixpanelQueryContracts.API.Events.Properties.Values.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Properties.Values.Request` (enum)
- `MixpanelQueryContracts.API.Events.Properties.Values.Request.ListQuery` (struct)
- `MixpanelQueryContracts.API.Events.Reply` (enum)
- `MixpanelQueryContracts.API.Events.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Events.Reply.Get.Data` (struct)
- `MixpanelQueryContracts.API.Events.Request` (enum)
- `MixpanelQueryContracts.API.Events.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Events.Request.GetQuery.Format` (enum)
- `MixpanelQueryContracts.API.Events.Request.GetQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Events.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Events.Top` (struct)
- `MixpanelQueryContracts.API.Events.Top.Interface` (protocol)
- `MixpanelQueryContracts.API.Events.Top.Reply` (enum)
- `MixpanelQueryContracts.API.Events.Top.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Events.Top.Reply.Get.Events` (struct)
- `MixpanelQueryContracts.API.Events.Top.Request` (enum)
- `MixpanelQueryContracts.API.Events.Top.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Events.Top.Request.GetQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Funnels` (struct)
- `MixpanelQueryContracts.API.Funnels.Interface` (protocol)
- `MixpanelQueryContracts.API.Funnels.List` (struct)
- `MixpanelQueryContracts.API.Funnels.List.Interface` (protocol)
- `MixpanelQueryContracts.API.Funnels.List.Reply` (enum)
- `MixpanelQueryContracts.API.Funnels.List.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Funnels.List.Request` (enum)
- `MixpanelQueryContracts.API.Funnels.List.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Funnels.Reply` (enum)
- `MixpanelQueryContracts.API.Funnels.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Funnels.Reply.Get.Data` (struct)
- `MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Analysis` (struct)
- `MixpanelQueryContracts.API.Funnels.Reply.Get.Data.Steps` (struct)
- `MixpanelQueryContracts.API.Funnels.Reply.Get.Meta` (struct)
- `MixpanelQueryContracts.API.Funnels.Request` (enum)
- `MixpanelQueryContracts.API.Funnels.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Funnels.Request.GetQuery.LengthUnit` (enum)
- `MixpanelQueryContracts.API.Funnels.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Insights` (struct)
- `MixpanelQueryContracts.API.Insights.Interface` (protocol)
- `MixpanelQueryContracts.API.Insights.Reply` (enum)
- `MixpanelQueryContracts.API.Insights.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Insights.Reply.Get.DateRange` (struct)
- `MixpanelQueryContracts.API.Insights.Request` (enum)
- `MixpanelQueryContracts.API.Insights.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Interface` (protocol)
- `MixpanelQueryContracts.API.Jql` (struct)
- `MixpanelQueryContracts.API.Jql.Interface` (protocol)
- `MixpanelQueryContracts.API.Jql.Request` (enum)
- `MixpanelQueryContracts.API.Jql.Request.Query` (struct)
- `MixpanelQueryContracts.API.Jql.Request.Query2` (struct)
- `MixpanelQueryContracts.API.Retention` (struct)
- `MixpanelQueryContracts.API.Retention.Addiction` (struct)
- `MixpanelQueryContracts.API.Retention.Addiction.Interface` (protocol)
- `MixpanelQueryContracts.API.Retention.Addiction.Reply` (enum)
- `MixpanelQueryContracts.API.Retention.Addiction.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Retention.Addiction.Request` (enum)
- `MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.AddictionUnit` (enum)
- `MixpanelQueryContracts.API.Retention.Addiction.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Retention.Interface` (protocol)
- `MixpanelQueryContracts.API.Retention.Reply` (enum)
- `MixpanelQueryContracts.API.Retention.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Retention.Request` (enum)
- `MixpanelQueryContracts.API.Retention.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Retention.Request.GetQuery.RetentionType` (enum)
- `MixpanelQueryContracts.API.Retention.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Segmentation` (struct)
- `MixpanelQueryContracts.API.Segmentation.Average` (struct)
- `MixpanelQueryContracts.API.Segmentation.Average.Interface` (protocol)
- `MixpanelQueryContracts.API.Segmentation.Average.Reply` (enum)
- `MixpanelQueryContracts.API.Segmentation.Average.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Segmentation.Average.Request` (enum)
- `MixpanelQueryContracts.API.Segmentation.Average.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Segmentation.Average.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Segmentation.Interface` (protocol)
- `MixpanelQueryContracts.API.Segmentation.Numeric` (struct)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Interface` (protocol)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Reply` (enum)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Reply.Get.Data` (struct)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Request` (enum)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Segmentation.Numeric.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Segmentation.Reply` (enum)
- `MixpanelQueryContracts.API.Segmentation.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Segmentation.Reply.Get.Data` (struct)
- `MixpanelQueryContracts.API.Segmentation.Request` (enum)
- `MixpanelQueryContracts.API.Segmentation.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Segmentation.Request.GetQuery.TypeValue` (enum)
- `MixpanelQueryContracts.API.Segmentation.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Segmentation.Sum` (struct)
- `MixpanelQueryContracts.API.Segmentation.Sum.Interface` (protocol)
- `MixpanelQueryContracts.API.Segmentation.Sum.Reply` (enum)
- `MixpanelQueryContracts.API.Segmentation.Sum.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Segmentation.Sum.Request` (enum)
- `MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery` (struct)
- `MixpanelQueryContracts.API.Segmentation.Sum.Request.GetQuery.Unit` (enum)
- `MixpanelQueryContracts.API.Stream` (struct)
- `MixpanelQueryContracts.API.Stream.Interface` (protocol)
- `MixpanelQueryContracts.API.Stream.Query` (struct)
- `MixpanelQueryContracts.API.Stream.Query.Interface` (protocol)
- `MixpanelQueryContracts.API.Stream.Query.Reply` (enum)
- `MixpanelQueryContracts.API.Stream.Query.Reply.Get` (struct)
- `MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results` (struct)
- `MixpanelQueryContracts.API.Stream.Query.Reply.Get.Results.Events` (struct)
- `MixpanelQueryContracts.API.Stream.Query.Request` (enum)
- `MixpanelQueryContracts.API.Stream.Query.Request.GetQuery` (struct)

### Mixpanel_Query_Types

- `Mixpanel.Query` (enum)
- `Mixpanel.Query.Failure` (typealias)

### Mixpanel_Test_Support

- `MixpanelContracts.API.Laws` (enum)
- `MixpanelExportContracts.API.Laws` (enum)
- `MixpanelIngestionContracts.API.Laws` (enum)
- `MixpanelQueryContracts.API.Laws` (enum)

### Mixpanel_Types

- `Mixpanel.Alternatives` (struct)
- `Mixpanel.Alternatives.Buffer` (typealias)
- `Mixpanel.Alternatives.Failure` (typealias)
- `Mixpanel.Alternatives.Input` (typealias)
- `Mixpanel.AnnotationTag` (struct)
- `Mixpanel.AnnotationsEntry` (struct)
- `Mixpanel.BatchUploadSchemasResponse` (struct)
- `Mixpanel.BatchUploadSchemasResponse.Results` (struct)
- `Mixpanel.CheckDeletionResponse` (struct)
- `Mixpanel.CheckRetrievalResponse` (struct)
- `Mixpanel.CheckRetrievalResponse.Results` (struct)
- `Mixpanel.CheckRetrievalResponse.Results.Status` (enum)
- `Mixpanel.CreateServiceAccountResponse` (struct)
- `Mixpanel.CreateServiceAccountResponse.Results` (struct)
- `Mixpanel.DatabricksClusterConfig` (struct)
- `Mixpanel.DatabricksClusterConfig.Autoscale` (struct)
- `Mixpanel.DatabricksClusterConfig.DataSecurityMode` (enum)
- `Mixpanel.DatabricksClusterConfig.RuntimeEngine` (enum)
- `Mixpanel.DatabricksParams` (struct)
- `Mixpanel.DeleteAnnotationsResponse` (struct)
- `Mixpanel.DeleteAnnotationsResponse.Results` (struct)
- `Mixpanel.DeleteExperimentApiResponse` (struct)
- `Mixpanel.DeleteExperimentApiResponse.Status` (enum)
- `Mixpanel.DeleteExperimentResponse` (enum)
- `Mixpanel.DeleteFeatureFlagApiResponse` (struct)
- `Mixpanel.DeleteFeatureFlagApiResponse.Status` (enum)
- `Mixpanel.DeleteFeatureFlagResponse` (enum)
- `Mixpanel.DeleteSchemasResponse` (struct)
- `Mixpanel.DeleteSchemasResponse.Results` (struct)
- `Mixpanel.DeletionJobResult` (struct)
- `Mixpanel.DeletionJobResult.Status` (enum)
- `Mixpanel.ExperimentApiErrorResponse` (struct)
- `Mixpanel.ExperimentApiErrorResponse.Error` (enum)
- `Mixpanel.ExperimentApiErrorResponse.Status` (enum)
- `Mixpanel.ExperimentApiResponse` (struct)
- `Mixpanel.ExperimentApiResponse.Status` (enum)
- `Mixpanel.FeatureFlagApiResponse` (struct)
- `Mixpanel.FeatureFlagApiResponse.ContentType` (enum)
- `Mixpanel.FeatureFlagApiResponse.DataGroupId` (enum)
- `Mixpanel.FeatureFlagApiResponse.ServingMethod` (enum)
- `Mixpanel.FeatureFlagApiResponse.Status` (enum)
- `Mixpanel.GetAnnotationsResponse` (struct)
- `Mixpanel.ImportJobHistory` (struct)
- `Mixpanel.ImportJobHistory.Runs` (struct)
- `Mixpanel.ImportJobHistory.Runs.Status` (enum)
- `Mixpanel.JobCreated` (struct)
- `Mixpanel.JobCreated.Results` (struct)
- `Mixpanel.ListAnnotationsResponse` (struct)
- `Mixpanel.ListExperimentApiResponse` (struct)
- `Mixpanel.ListExperimentResponse` (enum)
- `Mixpanel.ListFeatureFlagApiResponse` (struct)
- `Mixpanel.ListFeatureFlagResponse` (enum)
- `Mixpanel.ListSchemasResponse` (struct)
- `Mixpanel.ListServiceAccountsForProjectResponse` (struct)
- `Mixpanel.ListServiceAccountsForProjectResponse.Results` (struct)
- `Mixpanel.ListServiceAccountsForProjectResponse.Results.Role` (enum)
- `Mixpanel.ListServiceAccountsForProjectResponse.Results.TargetType` (enum)
- `Mixpanel.ListServiceAccountsResponse` (struct)
- `Mixpanel.ManagementApiErrorResponse` (struct)
- `Mixpanel.ManagementApiErrorResponse.Error` (enum)
- `Mixpanel.ManagementApiErrorResponse.Status` (enum)
- `Mixpanel.ManagementRollout` (struct)
- `Mixpanel.ManagementRuleSet` (struct)
- `Mixpanel.ManagementVariant` (struct)
- `Mixpanel.ManagementVariant.Value` (enum)
- `Mixpanel.ManagementVariantOverride` (struct)
- `Mixpanel.RuntimeEventRule` (struct)
- `Mixpanel.RuntimeEventRule.Duration` (enum)
- `Mixpanel.RuntimeEventRule.TimeWindow` (enum)
- `Mixpanel.Schema` (struct)
- `Mixpanel.Schema.Metadata` (struct)
- `Mixpanel.Schema.Metadata.ComMixpanel` (struct)
- `Mixpanel.Schema.Properties` (struct)
- `Mixpanel.Schema.Properties.Metadata` (struct)
- `Mixpanel.Schema.Properties.Metadata.ComMixpanel` (struct)
- `Mixpanel.Schema.Properties.TypeValue` (enum)
- `Mixpanel.SchemaEntry` (struct)
- `Mixpanel.SchemaEntry.EntityType` (enum)
- `Mixpanel.ServiceAccountRead` (struct)
- `Mixpanel.SimpleTag` (struct)
- `Mixpanel.SingleExperimentApiResponse` (struct)
- `Mixpanel.SingleExperimentApiResponse.Status` (enum)
- `Mixpanel.SingleExperimentResponse` (enum)
- `Mixpanel.SingleFeatureFlagApiResponse` (struct)
- `Mixpanel.SingleFeatureFlagApiResponse.Status` (enum)
- `Mixpanel.SingleFeatureFlagResponse` (enum)
- `Mixpanel.UploadSchemasResponse` (struct)
- `Mixpanel.UserInfo` (struct)
- `Mixpanel.WarehouseImport` (struct)
- `Mixpanel.WarehouseImport.ImportType` (enum)
- `Mixpanel.WarehouseImport.SyncMode` (enum)
- `Mixpanel.WarehouseImportDetail` (struct)
- `Mixpanel.WarehouseImportDetail.ImportType` (enum)
- `Mixpanel.WarehouseImportDetail.SyncMode` (enum)

## Operations

### `MixpanelContracts.API.DataDeletions.V3`

- `create(_:_:)`: `POST /api/app/data-deletions/v3.0`
- `get(trackingId:_:)`: `GET /api/app/data-deletions/v3.0/{trackingId}`
- `delete(trackingId:_:)`: `DELETE /api/app/data-deletions/v3.0/{trackingId}`

### `MixpanelContracts.API.DataRetrievals.V3`

- `create(_:_:)`: `POST /api/app/data-retrievals/v3.0`
- `get(trackingId:_:)`: `GET /api/app/data-retrievals/v3.0/{trackingId}`

### `MixpanelContracts.API.Organizations.ServiceAccounts`

- `list(organizationId:)`: `GET /api/app/organizations/{organizationId}/service-accounts`
- `create(organizationId:_:)`: `POST /api/app/organizations/{organizationId}/service-accounts`
- `get(organizationId:serviceAccountId:)`: `GET /api/app/organizations/{organizationId}/service-accounts/{serviceAccountId}`
- `delete(organizationId:serviceAccountId:)`: `DELETE /api/app/organizations/{organizationId}/service-accounts/{serviceAccountId}`

### `MixpanelContracts.API.Organizations.ServiceAccounts.AddToProject`

- `create(organizationId:_:)`: `POST /api/app/organizations/{organizationId}/service-accounts/add-to-project`

### `MixpanelContracts.API.Organizations.ServiceAccounts.RemoveFromProject`

- `create(organizationId:_:)`: `POST /api/app/organizations/{organizationId}/service-accounts/remove-from-project`

### `MixpanelContracts.API.Projects.Annotations`

- `list(projectId:_:)`: `GET /api/app/projects/{projectId}/annotations`
- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/annotations`
- `get(projectId:annotationId:)`: `GET /api/app/projects/{projectId}/annotations/{annotationId}`
- `update(projectId:annotationId:_:)`: `PATCH /api/app/projects/{projectId}/annotations/{annotationId}`
- `delete(projectId:annotationId:)`: `DELETE /api/app/projects/{projectId}/annotations/{annotationId}`

### `MixpanelContracts.API.Projects.Annotations.Tags`

- `list(projectId:)`: `GET /api/app/projects/{projectId}/annotations/tags`
- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/annotations/tags`

### `MixpanelContracts.API.Projects.Schemas`

- `list(projectId:)`: `GET /api/app/projects/{projectId}/schemas`
- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/schemas`
- `delete(projectId:)`: `DELETE /api/app/projects/{projectId}/schemas`
- `list(projectId:entityType:_:)`: `GET /api/app/projects/{projectId}/schemas/{entityType}`
- `delete(projectId:entityType:_:)`: `DELETE /api/app/projects/{projectId}/schemas/{entityType}`
- `get(projectId:entityType:name:)`: `GET /api/app/projects/{projectId}/schemas/{entityType}/{name}`
- `update(projectId:entityType:name:_:)`: `POST /api/app/projects/{projectId}/schemas/{entityType}/{name}`
- `delete(projectId:entityType:name:)`: `DELETE /api/app/projects/{projectId}/schemas/{entityType}/{name}`

### `MixpanelContracts.API.Projects.ServiceAccounts`

- `list(projectId:)`: `GET /api/app/projects/{projectId}/service-accounts`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports`

- `list(projectId:)`: `GET /api/app/projects/{projectId}/warehouse-sources/imports`
- `get(projectId:importId:)`: `GET /api/app/projects/{projectId}/warehouse-sources/imports/{importId}`
- `update(projectId:importId:_:)`: `PATCH /api/app/projects/{projectId}/warehouse-sources/imports/{importId}`
- `delete(projectId:importId:_:)`: `DELETE /api/app/projects/{projectId}/warehouse-sources/imports/{importId}`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.EventStream`

- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/warehouse-sources/imports/event-stream`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.Groups`

- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/warehouse-sources/imports/groups`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.History`

- `list(projectId:importId:)`: `GET /api/app/projects/{projectId}/warehouse-sources/imports/{importId}/history`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.LookupTable`

- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/warehouse-sources/imports/lookup-table`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.ManualSync`

- `run(projectId:importId:_:)`: `PUT /api/app/projects/{projectId}/warehouse-sources/imports/{importId}/manual-sync`

### `MixpanelContracts.API.Projects.WarehouseSources.Imports.People`

- `create(projectId:_:)`: `POST /api/app/projects/{projectId}/warehouse-sources/imports/people`

### `MixpanelContracts.API.Projects.Workspaces.FeatureFlags`

- `list(projectId:workspaceId:_:)`: `GET /api/app/projects/{projectId}/workspaces/{workspaceId}/feature-flags`
- `create(projectId:workspaceId:_:)`: `POST /api/app/projects/{projectId}/workspaces/{workspaceId}/feature-flags`
- `get(projectId:workspaceId:flagId:)`: `GET /api/app/projects/{projectId}/workspaces/{workspaceId}/feature-flags/{flagId}`
- `replace(projectId:workspaceId:flagId:_:)`: `PUT /api/app/projects/{projectId}/workspaces/{workspaceId}/feature-flags/{flagId}`
- `delete(projectId:workspaceId:flagId:)`: `DELETE /api/app/projects/{projectId}/workspaces/{workspaceId}/feature-flags/{flagId}`

### `MixpanelContracts.API.Workspaces.Experiments`

- `list(workspaceId:)`: `GET /api/app/workspaces/{workspaceId}/experiments`
- `create(workspaceId:_:)`: `POST /api/app/workspaces/{workspaceId}/experiments`
- `get(workspaceId:experimentId:)`: `GET /api/app/workspaces/{workspaceId}/experiments/{experimentId}`
- `update(workspaceId:experimentId:_:)`: `PATCH /api/app/workspaces/{workspaceId}/experiments/{experimentId}`
- `delete(workspaceId:experimentId:)`: `DELETE /api/app/workspaces/{workspaceId}/experiments/{experimentId}`

### `MixpanelContracts.API.Workspaces.Experiments.Archive`

- `create(workspaceId:experimentId:_:)`: `POST /api/app/workspaces/{workspaceId}/experiments/{experimentId}/archive`
- `delete(workspaceId:experimentId:)`: `DELETE /api/app/workspaces/{workspaceId}/experiments/{experimentId}/archive`

### `MixpanelContracts.API.Workspaces.Experiments.Decide`

- `update(workspaceId:experimentId:_:)`: `PATCH /api/app/workspaces/{workspaceId}/experiments/{experimentId}/decide`

### `MixpanelContracts.API.Workspaces.Experiments.ForceConclude`

- `run(workspaceId:experimentId:_:)`: `PUT /api/app/workspaces/{workspaceId}/experiments/{experimentId}/force_conclude`

### `MixpanelContracts.API.Workspaces.Experiments.Launch`

- `run(workspaceId:experimentId:_:)`: `PUT /api/app/workspaces/{workspaceId}/experiments/{experimentId}/launch`

### `MixpanelExportContracts.API.Export`

- `get(_:)`: `GET /api/2.0/export`

### `MixpanelExportContracts.API.Nessie.Pipeline.Cancel`

- `create(_:)`: `POST /api/2.0/nessie/pipeline/cancel`

### `MixpanelExportContracts.API.Nessie.Pipeline.Create`

- `create()`: `POST /api/2.0/nessie/pipeline/create`

### `MixpanelExportContracts.API.Nessie.Pipeline.Edit`

- `create()`: `POST /api/2.0/nessie/pipeline/edit`

### `MixpanelExportContracts.API.Nessie.Pipeline.Jobs`

- `list(_:)`: `GET /api/2.0/nessie/pipeline/jobs`

### `MixpanelExportContracts.API.Nessie.Pipeline.Pause`

- `create(_:)`: `POST /api/2.0/nessie/pipeline/pause`

### `MixpanelExportContracts.API.Nessie.Pipeline.Resume`

- `create(_:)`: `POST /api/2.0/nessie/pipeline/resume`

### `MixpanelExportContracts.API.Nessie.Pipeline.Status`

- `get(_:)`: `GET /api/2.0/nessie/pipeline/status`

### `MixpanelExportContracts.API.Nessie.Pipeline.Timeline`

- `get(_:)`: `GET /api/2.0/nessie/pipeline/timeline`

### `MixpanelIngestionContracts.API.Engage`

- `set(_:_:)`: `POST /engage`
- `setOnce(_:_:)`: `POST /engage`
- `add(_:_:)`: `POST /engage`
- `union(_:_:)`: `POST /engage`
- `append(_:_:)`: `POST /engage`
- `remove(_:_:)`: `POST /engage`
- `unset(_:_:)`: `POST /engage`
- `batch(_:_:)`: `POST /engage`
- `delete(_:_:)`: `POST /engage`

### `MixpanelIngestionContracts.API.Flags`

- `get(_:)`: `GET /flags`

### `MixpanelIngestionContracts.API.Flags.Definitions`

- `get(_:)`: `GET /flags/definitions`

### `MixpanelIngestionContracts.API.Groups`

- `set(_:_:)`: `POST /groups`
- `setOnce(_:_:)`: `POST /groups`
- `unset(_:_:)`: `POST /groups`
- `remove(_:_:)`: `POST /groups`
- `union(_:_:)`: `POST /groups`
- `batch(_:_:)`: `POST /groups`
- `delete(_:_:)`: `POST /groups`

### `MixpanelIngestionContracts.API.Import`

- `create(_:_:)`: `POST /import`
- `merge(_:_:)`: `POST /import`

### `MixpanelIngestionContracts.API.LookupTables`

- `list(_:)`: `GET /lookup-tables`
- `replace(id:_:_:)`: `PUT /lookup-tables/{id}`

### `MixpanelIngestionContracts.API.Track`

- `create(_:_:)`: `POST /track`
- `createIdentity(_:)`: `POST /track`
- `createAlias(_:)`: `POST /track`

### `MixpanelQueryContracts.API.Cohorts.List`

- `get(_:)`: `POST /api/query/cohorts/list`

### `MixpanelQueryContracts.API.Engage`

- `query(_:_:)`: `POST /api/query/engage`

### `MixpanelQueryContracts.API.Events`

- `get(_:)`: `GET /api/query/events`

### `MixpanelQueryContracts.API.Events.Names`

- `list(_:)`: `GET /api/query/events/names`

### `MixpanelQueryContracts.API.Events.Properties`

- `get(_:)`: `GET /api/query/events/properties`

### `MixpanelQueryContracts.API.Events.Properties.Top`

- `get(_:)`: `GET /api/query/events/properties/top`

### `MixpanelQueryContracts.API.Events.Properties.Values`

- `list(_:)`: `GET /api/query/events/properties/values`

### `MixpanelQueryContracts.API.Events.Top`

- `get(_:)`: `GET /api/query/events/top`

### `MixpanelQueryContracts.API.Funnels`

- `get(_:)`: `GET /api/query/funnels`

### `MixpanelQueryContracts.API.Funnels.List`

- `get(_:)`: `GET /api/query/funnels/list`

### `MixpanelQueryContracts.API.Insights`

- `get(_:)`: `GET /api/query/insights`

### `MixpanelQueryContracts.API.Jql`

- `query(_:_:)`: `POST /api/query/jql`

### `MixpanelQueryContracts.API.Retention`

- `get(_:)`: `GET /api/query/retention`

### `MixpanelQueryContracts.API.Retention.Addiction`

- `get(_:)`: `GET /api/query/retention/addiction`

### `MixpanelQueryContracts.API.Segmentation`

- `get(_:)`: `GET /api/query/segmentation`

### `MixpanelQueryContracts.API.Segmentation.Average`

- `get(_:)`: `GET /api/query/segmentation/average`

### `MixpanelQueryContracts.API.Segmentation.Numeric`

- `get(_:)`: `GET /api/query/segmentation/numeric`

### `MixpanelQueryContracts.API.Segmentation.Sum`

- `get(_:)`: `GET /api/query/segmentation/sum`

### `MixpanelQueryContracts.API.Stream.Query`

- `get(_:)`: `GET /api/query/stream/query`

## Laws

- `Mixpanel.API.Laws.reads(_:)`
- `Mixpanel.Export.API.Laws.reads(_:)`
- `Mixpanel.Ingestion.API.Laws.reads(_:)`
- `Mixpanel.Query.API.Laws.reads(_:)`

## Left out

- The 25 operations of `platform.openapi.json` (data definitions and their tags, and the query of audit logs) and the
  `POST /insights/query` of `insights.openapi.json`: those files state no licence.
- The stream of `GET /export` ends where Mixpanel closes it: Mixpanel states no end, so a stream that is cut off is not
  told apart from a whole one.
- Signing up for or renewing an OAuth token.

## Notice

The descriptions in `Tests/Fixtures` are Mixpanel's and keep their own licence (MIT, `Tests/Fixtures/LICENSE`). The
AGPL and commercial licence cover only what this package adds. Unofficial and not affiliated with Mixpanel.
