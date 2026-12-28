# mixpanel-api

Unofficial Swift interface for Mixpanel's API, written from Mixpanel's own OpenAPI descriptions.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/mixpanel-api", branch: "main")`
- `.product(name: "Mixpanel", package: "mixpanel-api")`
- `.product(name: "Mixpanel Ingestion", package: "mixpanel-api")`
- `.product(name: "Mixpanel Query", package: "mixpanel-api")`
- `.product(name: "Mixpanel Export", package: "mixpanel-api")`
- `.product(name: "Mixpanel HTTP Client", package: "mixpanel-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Mixpanel Test Support", package: "mixpanel-api")`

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
