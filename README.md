# pinecone-api

An unofficial interface for the Pinecone API. Not affiliated with Pinecone.

An unofficial Swift interface for the Pinecone API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/pinecone-api", branch: "main")`
- `.product(name: "Pinecone", package: "pinecone-api")`
- `.product(name: "Pinecone Index", package: "pinecone-api")`
- `.product(name: "Pinecone Assistant", package: "pinecone-api")`
- `.product(name: "Pinecone Evaluation", package: "pinecone-api")`
- `.product(name: "Pinecone Nexus", package: "pinecone-api")`
- `.product(name: "Pinecone HTTP Client", package: "pinecone-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Pinecone Test Support", package: "pinecone-api")`

## Products

- `Pinecone` (library)
- `Pinecone Index` (library)
- `Pinecone Assistant` (library)
- `Pinecone Evaluation` (library)
- `Pinecone Nexus` (library)
- `Pinecone HTTP Client` (library)
- `Pinecone Test Support` (library)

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

### `PineconeAssistantContracts.API.Chat`

- `createStream(assistantName:_:)`: `POST /`
- `create(assistantName:_:)`: `POST /`
- `context(assistantName:_:)`: `POST /`

### `PineconeAssistantContracts.API.Chat.Chat.Completions`

- `createStream(assistantName:_:)`: `POST /`
- `create(assistantName:_:)`: `POST /`

### `PineconeAssistantContracts.API.Files`

- `list(assistantName:_:)`: `GET /`
- `upload(assistantName:_:_:)`: `POST /`
- `get(assistantName:assistantFileId:_:)`: `GET /`
- `replace(assistantName:assistantFileId:_:_:)`: `PUT /`
- `delete(assistantName:assistantFileId:)`: `DELETE /`

### `PineconeAssistantContracts.API.Operations`

- `list(assistantName:_:)`: `GET /`
- `get(assistantName:operationId:)`: `GET /`

### `PineconeContracts.API.Admin.ApiKeys`

- `get(apiKeyId:)`: `GET /`
- `update(apiKeyId:_:)`: `PATCH /`
- `delete(apiKeyId:)`: `DELETE /`

### `PineconeContracts.API.Admin.CostUsageExports`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(costUsageExportId:)`: `GET /`

### `PineconeContracts.API.Admin.Invites`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(inviteId:)`: `GET /`
- `delete(inviteId:)`: `DELETE /`
- `resend(inviteId:)`: `POST /`

### `PineconeContracts.API.Admin.Organizations`

- `list()`: `GET /`
- `get(organizationId:)`: `GET /`
- `update(organizationId:_:)`: `PATCH /`
- `delete(organizationId:)`: `DELETE /`

### `PineconeContracts.API.Admin.Projects`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `PATCH /`
- `delete(projectId:)`: `DELETE /`

### `PineconeContracts.API.Admin.Projects.ApiKeys`

- `list(projectId:)`: `GET /`
- `create(projectId:_:)`: `POST /`

### `PineconeContracts.API.Admin.RoleBindings`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(roleBindingId:)`: `GET /`
- `delete(roleBindingId:)`: `DELETE /`

### `PineconeContracts.API.Admin.ServiceAccounts`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(serviceAccountId:)`: `GET /`
- `update(serviceAccountId:_:)`: `PATCH /`
- `delete(serviceAccountId:)`: `DELETE /`
- `rotateSecret(serviceAccountId:)`: `POST /`

### `PineconeContracts.API.Admin.Users`

- `list(_:)`: `GET /`
- `get(userId:)`: `GET /`
- `delete(userId:)`: `DELETE /`

### `PineconeContracts.API.Assistants`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(assistantName:)`: `GET /`
- `update(assistantName:_:)`: `PATCH /`
- `delete(assistantName:)`: `DELETE /`

### `PineconeContracts.API.BackupSchedules`

- `get(scheduleId:)`: `GET /`
- `update(scheduleId:_:)`: `PATCH /`
- `delete(scheduleId:)`: `DELETE /`

### `PineconeContracts.API.BackupSchedules.History`

- `list(scheduleId:_:)`: `GET /`

### `PineconeContracts.API.Backups`

- `list(_:)`: `GET /`
- `get(backupId:)`: `GET /`
- `delete(backupId:)`: `DELETE /`
- `createIndex(backupId:_:)`: `POST /`

### `PineconeContracts.API.Collections`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(collectionName:)`: `GET /`
- `delete(collectionName:)`: `DELETE /`

### `PineconeContracts.API.ConversionJobs`

- `list(_:)`: `GET /`
- `get(jobId:)`: `GET /`
- `cancel(jobId:)`: `POST /`

### `PineconeContracts.API.EmbedValue`

- `create(_:)`: `POST /`

### `PineconeContracts.API.Indexes`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(indexName:)`: `GET /`
- `update(indexName:_:)`: `PATCH /`
- `delete(indexName:)`: `DELETE /`
- `convert(indexName:_:)`: `POST /`

### `PineconeContracts.API.Indexes.BackupSchedules`

- `list(indexName:_:)`: `GET /`
- `create(indexName:_:)`: `POST /`

### `PineconeContracts.API.Indexes.Backups`

- `list(indexName:_:)`: `GET /`
- `create(indexName:_:)`: `POST /`

### `PineconeContracts.API.Indexes.CreateForModel`

- `create(_:)`: `POST /`

### `PineconeContracts.API.Models`

- `list(_:)`: `GET /`
- `get(modelName:)`: `GET /`

### `PineconeContracts.API.Oauth.Token`

- `create(_:)`: `POST /`

### `PineconeContracts.API.Prometheus.Projects.Metrics.Discover`

- `list(projectId:)`: `GET /`

### `PineconeContracts.API.Rerank`

- `create(_:)`: `POST /`

### `PineconeContracts.API.RestoreJobs`

- `list(_:)`: `GET /`
- `get(jobId:)`: `GET /`

### `PineconeContracts.API.Workspaces`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(workspaceName:)`: `GET /`
- `delete(workspaceName:)`: `DELETE /`

### `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment`

- `create(_:)`: `POST /`

### `PineconeIndexContracts.API.Bulk.Imports`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `PineconeIndexContracts.API.DescribeIndexStats`

- `get(_:)`: `POST /`

### `PineconeIndexContracts.API.NamespaceAliases`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(aliasName:)`: `GET /`
- `update(aliasName:_:)`: `PATCH /`
- `delete(aliasName:)`: `DELETE /`

### `PineconeIndexContracts.API.Namespaces`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(namespace:)`: `GET /`
- `delete(namespace:)`: `DELETE /`

### `PineconeIndexContracts.API.Namespaces.Documents.Delete`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Namespaces.Documents.Fetch`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Namespaces.Documents.List`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Namespaces.Documents.Search`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Namespaces.Documents.Update`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Namespaces.Documents.Upsert`

- `create(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Query`

- `create(_:)`: `POST /`

### `PineconeIndexContracts.API.Records.Namespaces`

- `upsert(namespace:_:)`: `POST /`
- `search(namespace:_:)`: `POST /`

### `PineconeIndexContracts.API.Vectors.Delete`

- `create(_:)`: `POST /`

### `PineconeIndexContracts.API.Vectors.Fetch`

- `get(_:)`: `GET /`

### `PineconeIndexContracts.API.Vectors.FetchByMetadata`

- `create(_:)`: `POST /`

### `PineconeIndexContracts.API.Vectors.List`

- `get(_:)`: `GET /`

### `PineconeIndexContracts.API.Vectors.Update`

- `create(_:)`: `POST /`

### `PineconeIndexContracts.API.Vectors.Upsert`

- `create(_:)`: `POST /`

### `PineconeNexusContracts.API.Auth`

- `get()`: `GET /`

### `PineconeNexusContracts.API.Auth.Login`

- `create(_:)`: `POST /`

### `PineconeNexusContracts.API.Connectors`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `PineconeNexusContracts.API.Connectors.Items`

- `get(id:_:)`: `GET /`

### `PineconeNexusContracts.API.Connectors.Keys`

- `create(provider:_:)`: `POST /`

### `PineconeNexusContracts.API.Connectors.Oauth.Start`

- `get(provider:_:)`: `GET /`

### `PineconeNexusContracts.API.Contexts`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(slug:)`: `GET /`
- `replace(slug:_:)`: `PUT /`
- `delete(slug:)`: `DELETE /`
- `optimize(slug:_:)`: `POST /`
- `explore(slug:_:)`: `POST /`
- `profile(slug:_:)`: `POST /`
- `sourceMetadataSearch(slug:_:)`: `POST /`

### `PineconeNexusContracts.API.Contexts.Connectors`

- `list(slug:)`: `GET /`
- `replace(slug:connectorId:_:)`: `PUT /`

### `PineconeNexusContracts.API.Contexts.Curate`

- `get(slug:)`: `GET /`
- `create(slug:_:)`: `POST /`

### `PineconeNexusContracts.API.Contexts.Curate.DeleteSources`

- `create(slug:_:)`: `POST /`

### `PineconeNexusContracts.API.Contexts.Import`

- `callAsFunction(slug:_:)`

### `PineconeNexusContracts.API.Contexts.Import.Upload`

- `create(slug:_:_:)`: `POST /`

### `PineconeNexusContracts.API.Contexts.Knowledge.List`

- `list(slug:_:)`
- `list(slug:path:_:)`

### `PineconeNexusContracts.API.Contexts.Knowledge.Read`

- `get(slug:path:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Knowledge.Stats`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Manifest`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Source.Delete`

- `delete(slug:path:)`: `DELETE /`

### `PineconeNexusContracts.API.Contexts.Source.List`

- `list(slug:_:)`
- `list(slug:path:_:)`

### `PineconeNexusContracts.API.Contexts.Source.Manifest`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Source.Read`

- `get(slug:path:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Source.Stats`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.SourceMetadata`

- `replace(slug:_:)`: `PUT /`
- `get(slug:path:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.SourceMetadataFields`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Contexts.Tasks.Stats`

- `get(slug:)`: `GET /`

### `PineconeNexusContracts.API.Manifest.Templates`

- `list()`: `GET /`

### `PineconeNexusContracts.API.Models`

- `list()`: `GET /`

### `PineconeNexusContracts.API.Project`

- `get()`: `GET /`

### `PineconeNexusContracts.API.Queries`

- `get(id:)`: `GET /`
- `cancel(id:)`: `POST /`
- `feedback(id:_:)`: `POST /`

### `PineconeNexusContracts.API.Queries.Events`

- `get(id:_:)`: `GET /`

### `PineconeNexusContracts.API.Queries.Trace`

- `get(id:)`: `GET /`

### `PineconeNexusContracts.API.Query`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `PineconeNexusContracts.API.Sessions`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `PineconeNexusContracts.API.Stats`

- `get()`: `GET /`

### `PineconeNexusContracts.API.Tasks`

- `list(_:)`: `GET /`
- `get(id:_:)`: `GET /`
- `delete(id:_:)`: `DELETE /`

### `PineconeNexusContracts.API.Tasks.Files.Delete`

- `delete(id:path:)`: `DELETE /`

### `PineconeNexusContracts.API.Tasks.Files.List`

- `list(id:path:_:)`
- `list(id:_:)`

### `PineconeNexusContracts.API.Tasks.Files.Metadata`

- `get(id:path:)`: `GET /`

### `PineconeNexusContracts.API.Tasks.Files.Read`

- `get(id:path:)`: `GET /`

## Laws

- `Pinecone.API.Laws.reads(_:)`
- `Pinecone.Assistant.API.Laws.reads(_:)`
- `Pinecone.Evaluation.API.Laws.reads(_:)`
- `Pinecone.Index.API.Laws.reads(_:)`
- `Pinecone.Nexus.API.Laws.reads(_:)`

## Left out

- The gRPC service of `db_data_2026-10.proto`: this package holds the HTTP API.
- The version `2026-01.alpha` and what the vendor offers only under `X-Pinecone-Api-Version: unstable`.
- Keeping and renewing an access token: `oauth.token.create` gives it; `Pinecone.client(at:token:over:)` sends the one it is given.

## Notice

`Tests/Fixtures/` holds Pinecone's own description, eleven files and 178 operations of version 2026-10, copied unchanged from [pinecone-io/pinecone-api](https://github.com/pinecone-io/pinecone-api/tree/ba55db9f1929/2026-10). They keep their own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Pinecone, which neither makes nor endorses it.

The calls stand by the address they go to: `Pinecone` at `api.pinecone.io` (indexes, inference, projects, assistants, workspaces, and `oauth.token` at `login.pinecone.io`), `Pinecone.Index` at the host of one index, `Pinecone.Assistant` at the host of an assistant, `Pinecone.Evaluation` at the evaluation host of a region, and `Pinecone.Nexus` at the host of a Nexus deployment. `Pinecone.client(at:key:over:)` with `Pinecone.origin()`, `Pinecone.origin(of:)` or `Pinecone.origin(in:)` sends them with the key and the version. The token call takes a client without a key.

The streamed calls end as the vendor states: a chat at the part `message_end`, a chat completion at `[DONE]`, and a query turn with the whole query. `swift run --traits Generator "Pinecone Generator" generate --description Tests/Fixtures/<file> --profile Tests/Fixtures/<profile> --record Tests/Fixtures/<record>` writes the code again, once for each of the five profiles, and `coverage` in the place of `generate` lists what is missing.
