# Notice

The thirteen `*.openapi.yaml` files in this folder are Mixpanel's descriptions of its API, copied from the folder
`openapi` of https://github.com/mixpanel/docs on `main`, under the same names. They are unchanged. The weekly update (`.github/workflows/update.yml`) copies them again, from the addresses in `source.json`, so the history of each file says when its copy was made.

Each of them states the MIT License (`info.license`). The repository holds no licence file, so `LICENSE` beside them
is the standard text of that licence, added here with Mixpanel as the holder. This package is not affiliated with
Mixpanel.

`insights.openapi.json` and `platform.openapi.json` of the same folder are not copied: they state no licence.

## Parts

One namespace for each address of the API. A part with more than one file joins them with the profile's `also`.

| Namespace | Address | Files |
|---|---|---|
| `Mixpanel` | `mixpanel.com/api/app` | `annotations`, `experiments`, `feature-flags-management`, `gdpr`, `lexicon-schemas`, `service-accounts`, `warehouse-connectors` |
| `Mixpanel.Ingestion` | `api.mixpanel.com` | `ingestion`, `identity`, `feature-flags` |
| `Mixpanel.Query` | `mixpanel.com/api/query` | `query` |
| `Mixpanel.Export` | `data.mixpanel.com/api/2.0` | `export`, `data-pipelines` |

## Corrections

The generator reads the descriptions with the corrections of the profiles. No description is changed.

| Correction | Source |
|---|---|
| `POST /import` of `identity` (merge two ids) is named `/import#identity-merge`, and still sent to `/import` | it is a second operation at the method and address of `ingestion`'s import |
| the paths of `feature-flags-management` write `{projectId}`, as the other files do, for `{project_id}` | one place has one name |
| the body of that merge has a property `token` | the file requires `token` and does not declare it |
| `group-union` requires `$union` and `group-delete` requires `$delete`, for `$unset` and `$set` | the file requires properties it does not declare; the descriptions of the two bodies name `$union` and `$delete` |
| the reply of `GET /export` is lines of JSON, each an event with `event` and `properties` | the description of the reply itself: "one event per line where each line is a valid JSON object" (JSONL) |

The headers `Content-Type`, `Content-Encoding` and `Accept-Encoding` are not written: the client sets them.
