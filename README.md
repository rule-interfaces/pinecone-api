# pinecone-api

An unofficial interface for the Pinecone API. Not affiliated with or endorsed by Pinecone.

An unofficial Swift interface for the Pinecone API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/pinecone-api", branch: "main")`
- `.product(name: "Pinecone", package: "pinecone-api")`
- `.product(name: "Pinecone Index", package: "pinecone-api")`
- `.product(name: "Pinecone Assistant", package: "pinecone-api")`
- `.product(name: "Pinecone Evaluation", package: "pinecone-api")`
- `.product(name: "Pinecone Nexus", package: "pinecone-api")`
- `.product(name: "Pinecone HTTP Client", package: "pinecone-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Pinecone Test Support", package: "pinecone-api")`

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

## Interface

### Pinecone

- `Pinecone.API` (typealias)
- `Pinecone.Path` (struct)
- `Pinecone.Path.Admin` (struct)
- `Pinecone.Path.Admin.ApiKey` (struct)
- `Pinecone.Path.Admin.ApiKeys` (struct)
- `Pinecone.Path.Admin.CostUsageExport` (struct)
- `Pinecone.Path.Admin.CostUsageExports` (struct)
- `Pinecone.Path.Admin.Invite` (struct)
- `Pinecone.Path.Admin.Invites` (struct)
- `Pinecone.Path.Admin.Organization` (struct)
- `Pinecone.Path.Admin.Organizations` (struct)
- `Pinecone.Path.Admin.Project` (struct)
- `Pinecone.Path.Admin.Project.ApiKeys` (struct)
- `Pinecone.Path.Admin.Projects` (struct)
- `Pinecone.Path.Admin.RoleBinding` (struct)
- `Pinecone.Path.Admin.RoleBindings` (struct)
- `Pinecone.Path.Admin.ServiceAccount` (struct)
- `Pinecone.Path.Admin.ServiceAccounts` (struct)
- `Pinecone.Path.Admin.User` (struct)
- `Pinecone.Path.Admin.Users` (struct)
- `Pinecone.Path.Assistant` (struct)
- `Pinecone.Path.Assistants` (struct)
- `Pinecone.Path.Backup` (struct)
- `Pinecone.Path.BackupSchedule` (struct)
- `Pinecone.Path.BackupSchedule.History` (struct)
- `Pinecone.Path.BackupSchedules` (struct)
- `Pinecone.Path.Backups` (struct)
- `Pinecone.Path.Collection` (struct)
- `Pinecone.Path.Collections` (struct)
- `Pinecone.Path.ConversionJob` (struct)
- `Pinecone.Path.ConversionJobs` (struct)
- `Pinecone.Path.Embed` (struct)
- `Pinecone.Path.Index` (struct)
- `Pinecone.Path.Index.BackupSchedules` (struct)
- `Pinecone.Path.Index.Backups` (struct)
- `Pinecone.Path.Indexes` (struct)
- `Pinecone.Path.Indexes.CreateForModel` (struct)
- `Pinecone.Path.Model` (struct)
- `Pinecone.Path.Models` (struct)
- `Pinecone.Path.Oauth` (struct)
- `Pinecone.Path.Oauth.Token` (struct)
- `Pinecone.Path.Prometheus` (struct)
- `Pinecone.Path.Prometheus.Project` (struct)
- `Pinecone.Path.Prometheus.Project.Metrics` (struct)
- `Pinecone.Path.Prometheus.Project.Metrics.Discover` (struct)
- `Pinecone.Path.Prometheus.Projects` (struct)
- `Pinecone.Path.Rerank` (struct)
- `Pinecone.Path.RestoreJob` (struct)
- `Pinecone.Path.RestoreJobs` (struct)
- `Pinecone.Path.Workspace` (struct)
- `Pinecone.Path.Workspaces` (struct)
- `PineconeContracts` (enum)
- `PineconeContracts.API` (struct)
- `PineconeContracts.API.Admin` (struct)
- `PineconeContracts.API.Admin.ApiKeys` (struct)
- `PineconeContracts.API.Admin.ApiKeys.Interface` (protocol)
- `PineconeContracts.API.Admin.ApiKeys.Request` (enum)
- `PineconeContracts.API.Admin.ApiKeys.Request.Update` (struct)
- `PineconeContracts.API.Admin.CostUsageExports` (struct)
- `PineconeContracts.API.Admin.CostUsageExports.Interface` (protocol)
- `PineconeContracts.API.Admin.CostUsageExports.Request` (enum)
- `PineconeContracts.API.Admin.CostUsageExports.Request.Create` (struct)
- `PineconeContracts.API.Admin.CostUsageExports.Request.ListQuery` (struct)
- `PineconeContracts.API.Admin.Interface` (protocol)
- `PineconeContracts.API.Admin.Invites` (struct)
- `PineconeContracts.API.Admin.Invites.Interface` (protocol)
- `PineconeContracts.API.Admin.Invites.Request` (enum)
- `PineconeContracts.API.Admin.Invites.Request.Create` (struct)
- `PineconeContracts.API.Admin.Invites.Request.ListQuery` (struct)
- `PineconeContracts.API.Admin.Organizations` (struct)
- `PineconeContracts.API.Admin.Organizations.Interface` (protocol)
- `PineconeContracts.API.Admin.Organizations.Request` (enum)
- `PineconeContracts.API.Admin.Organizations.Request.Update` (struct)
- `PineconeContracts.API.Admin.Projects` (struct)
- `PineconeContracts.API.Admin.Projects.ApiKeys` (struct)
- `PineconeContracts.API.Admin.Projects.ApiKeys.Interface` (protocol)
- `PineconeContracts.API.Admin.Projects.ApiKeys.Request` (enum)
- `PineconeContracts.API.Admin.Projects.ApiKeys.Request.Create` (struct)
- `PineconeContracts.API.Admin.Projects.Interface` (protocol)
- `PineconeContracts.API.Admin.Projects.Request` (enum)
- `PineconeContracts.API.Admin.Projects.Request.Create` (struct)
- `PineconeContracts.API.Admin.Projects.Request.Update` (struct)
- `PineconeContracts.API.Admin.RoleBindings` (struct)
- `PineconeContracts.API.Admin.RoleBindings.Interface` (protocol)
- `PineconeContracts.API.Admin.RoleBindings.Request` (enum)
- `PineconeContracts.API.Admin.RoleBindings.Request.Create` (struct)
- `PineconeContracts.API.Admin.RoleBindings.Request.ListQuery` (struct)
- `PineconeContracts.API.Admin.ServiceAccounts` (struct)
- `PineconeContracts.API.Admin.ServiceAccounts.Interface` (protocol)
- `PineconeContracts.API.Admin.ServiceAccounts.Request` (enum)
- `PineconeContracts.API.Admin.ServiceAccounts.Request.Create` (struct)
- `PineconeContracts.API.Admin.ServiceAccounts.Request.ListQuery` (struct)
- `PineconeContracts.API.Admin.ServiceAccounts.Request.Update` (struct)
- `PineconeContracts.API.Admin.Users` (struct)
- `PineconeContracts.API.Admin.Users.Interface` (protocol)
- `PineconeContracts.API.Admin.Users.Request` (enum)
- `PineconeContracts.API.Admin.Users.Request.ListQuery` (struct)
- `PineconeContracts.API.Assistants` (struct)
- `PineconeContracts.API.Assistants.Interface` (protocol)
- `PineconeContracts.API.Assistants.Request` (enum)
- `PineconeContracts.API.Assistants.Request.Create` (struct)
- `PineconeContracts.API.Assistants.Request.ListQuery` (struct)
- `PineconeContracts.API.Assistants.Request.Update` (struct)
- `PineconeContracts.API.BackupSchedules` (struct)
- `PineconeContracts.API.BackupSchedules.History` (struct)
- `PineconeContracts.API.BackupSchedules.History.Interface` (protocol)
- `PineconeContracts.API.BackupSchedules.History.Request` (enum)
- `PineconeContracts.API.BackupSchedules.History.Request.ListQuery` (struct)
- `PineconeContracts.API.BackupSchedules.Interface` (protocol)
- `PineconeContracts.API.BackupSchedules.Request` (enum)
- `PineconeContracts.API.BackupSchedules.Request.Update` (struct)
- `PineconeContracts.API.Backups` (struct)
- `PineconeContracts.API.Backups.Interface` (protocol)
- `PineconeContracts.API.Backups.Request` (enum)
- `PineconeContracts.API.Backups.Request.CreateIndex` (struct)
- `PineconeContracts.API.Backups.Request.ListQuery` (struct)
- `PineconeContracts.API.Collections` (struct)
- `PineconeContracts.API.Collections.Interface` (protocol)
- `PineconeContracts.API.Collections.Request` (enum)
- `PineconeContracts.API.Collections.Request.Create` (struct)
- `PineconeContracts.API.ConversionJobs` (struct)
- `PineconeContracts.API.ConversionJobs.Interface` (protocol)
- `PineconeContracts.API.ConversionJobs.Request` (enum)
- `PineconeContracts.API.ConversionJobs.Request.ListQuery` (struct)
- `PineconeContracts.API.EmbedValue` (struct)
- `PineconeContracts.API.EmbedValue.Interface` (protocol)
- `PineconeContracts.API.EmbedValue.Request` (enum)
- `PineconeContracts.API.EmbedValue.Request.Create` (struct)
- `PineconeContracts.API.EmbedValue.Request.Create.Inputs` (struct)
- `PineconeContracts.API.Indexes` (struct)
- `PineconeContracts.API.Indexes.BackupSchedules` (struct)
- `PineconeContracts.API.Indexes.BackupSchedules.Interface` (protocol)
- `PineconeContracts.API.Indexes.BackupSchedules.Request` (enum)
- `PineconeContracts.API.Indexes.BackupSchedules.Request.Create` (struct)
- `PineconeContracts.API.Indexes.BackupSchedules.Request.ListQuery` (struct)
- `PineconeContracts.API.Indexes.Backups` (struct)
- `PineconeContracts.API.Indexes.Backups.Interface` (protocol)
- `PineconeContracts.API.Indexes.Backups.Request` (enum)
- `PineconeContracts.API.Indexes.Backups.Request.Create` (struct)
- `PineconeContracts.API.Indexes.Backups.Request.ListQuery` (struct)
- `PineconeContracts.API.Indexes.CreateForModel` (struct)
- `PineconeContracts.API.Indexes.CreateForModel.Interface` (protocol)
- `PineconeContracts.API.Indexes.CreateForModel.Request` (enum)
- `PineconeContracts.API.Indexes.CreateForModel.Request.Create` (struct)
- `PineconeContracts.API.Indexes.CreateForModel.Request.Create.Embed` (struct)
- `PineconeContracts.API.Indexes.Interface` (protocol)
- `PineconeContracts.API.Indexes.Request` (enum)
- `PineconeContracts.API.Indexes.Request.Convert` (struct)
- `PineconeContracts.API.Indexes.Request.Create` (struct)
- `PineconeContracts.API.Indexes.Request.Update` (struct)
- `PineconeContracts.API.Interface` (protocol)
- `PineconeContracts.API.Models` (struct)
- `PineconeContracts.API.Models.Interface` (protocol)
- `PineconeContracts.API.Models.Request` (enum)
- `PineconeContracts.API.Models.Request.ListQuery` (struct)
- `PineconeContracts.API.Oauth` (struct)
- `PineconeContracts.API.Oauth.Interface` (protocol)
- `PineconeContracts.API.Oauth.Token` (struct)
- `PineconeContracts.API.Oauth.Token.Interface` (protocol)
- `PineconeContracts.API.Oauth.Token.Request` (enum)
- `PineconeContracts.API.Oauth.Token.Request.Create` (struct)
- `PineconeContracts.API.Prometheus` (struct)
- `PineconeContracts.API.Prometheus.Interface` (protocol)
- `PineconeContracts.API.Prometheus.Projects` (struct)
- `PineconeContracts.API.Prometheus.Projects.Interface` (protocol)
- `PineconeContracts.API.Prometheus.Projects.Metrics` (struct)
- `PineconeContracts.API.Prometheus.Projects.Metrics.Discover` (struct)
- `PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Interface` (protocol)
- `PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Reply` (enum)
- `PineconeContracts.API.Prometheus.Projects.Metrics.Discover.Reply.List` (struct)
- `PineconeContracts.API.Prometheus.Projects.Metrics.Interface` (protocol)
- `PineconeContracts.API.Rerank` (struct)
- `PineconeContracts.API.Rerank.Interface` (protocol)
- `PineconeContracts.API.Rerank.Request` (enum)
- `PineconeContracts.API.Rerank.Request.Create` (struct)
- `PineconeContracts.API.RestoreJobs` (struct)
- `PineconeContracts.API.RestoreJobs.Interface` (protocol)
- `PineconeContracts.API.RestoreJobs.Request` (enum)
- `PineconeContracts.API.RestoreJobs.Request.ListQuery` (struct)
- `PineconeContracts.API.Workspaces` (struct)
- `PineconeContracts.API.Workspaces.Interface` (protocol)
- `PineconeContracts.API.Workspaces.Request` (enum)
- `PineconeContracts.API.Workspaces.Request.Create` (struct)
- `PineconeContracts.API.Workspaces.Request.ListQuery` (struct)

### Pinecone_Access

- `Pinecone` (enum)
- `Pinecone.Failure` (enum)
- `Pinecone.Failure.Explanation` (struct)
- `Pinecone.Failure.Refusal` (struct)
- `Pinecone.Failure.Refusal.Body` (typealias)
- `Pinecone.Failure.Refusal.Buffer` (typealias)
- `Pinecone.Failure.Refusal.Failure` (typealias)
- `Pinecone.Failure.Refusal.Input` (typealias)
- `Pinecone.Failure.Refusal.Output` (typealias)
- `Pinecone.Host` (struct)
- `Pinecone.Key` (struct)
- `Pinecone.Region` (enum)
- `Pinecone.Token` (struct)

### Pinecone_Assistant

- `Pinecone.Assistant.API` (typealias)
- `Pinecone.Assistant.Path` (struct)
- `Pinecone.Assistant.Path.AssistantFile` (struct)
- `Pinecone.Assistant.Path.Chat` (struct)
- `Pinecone.Assistant.Path.Chat.Item` (struct)
- `Pinecone.Assistant.Path.Chat.Item.Chat` (struct)
- `Pinecone.Assistant.Path.Chat.Item.Chat.Completions` (struct)
- `Pinecone.Assistant.Path.Files` (struct)
- `Pinecone.Assistant.Path.Files.Item` (struct)
- `Pinecone.Assistant.Path.Operation` (struct)
- `Pinecone.Assistant.Path.Operations` (struct)
- `Pinecone.Assistant.Path.Operations.Item` (struct)
- `PineconeAssistantContracts` (enum)
- `PineconeAssistantContracts.API` (struct)
- `PineconeAssistantContracts.API.Chat` (struct)
- `PineconeAssistantContracts.API.Chat.Chat` (struct)
- `PineconeAssistantContracts.API.Chat.Chat.Completions` (struct)
- `PineconeAssistantContracts.API.Chat.Chat.Completions.CreateStream.Part` (typealias)
- `PineconeAssistantContracts.API.Chat.Chat.Completions.Interface` (protocol)
- `PineconeAssistantContracts.API.Chat.Chat.Completions.Request` (enum)
- `PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create` (struct)
- `PineconeAssistantContracts.API.Chat.Chat.Interface` (protocol)
- `PineconeAssistantContracts.API.Chat.CreateStream.Part` (typealias)
- `PineconeAssistantContracts.API.Chat.Interface` (protocol)
- `PineconeAssistantContracts.API.Chat.Request` (enum)
- `PineconeAssistantContracts.API.Chat.Request.Context` (struct)
- `PineconeAssistantContracts.API.Chat.Request.Create` (struct)
- `PineconeAssistantContracts.API.Files` (struct)
- `PineconeAssistantContracts.API.Files.Interface` (protocol)
- `PineconeAssistantContracts.API.Files.Reply` (enum)
- `PineconeAssistantContracts.API.Files.Reply.DeleteHeaders` (struct)
- `PineconeAssistantContracts.API.Files.Reply.DeleteHeaders.Values` (struct)
- `PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders` (struct)
- `PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders.Values` (struct)
- `PineconeAssistantContracts.API.Files.Reply.UploadHeaders` (struct)
- `PineconeAssistantContracts.API.Files.Reply.UploadHeaders.Values` (struct)
- `PineconeAssistantContracts.API.Files.Request` (enum)
- `PineconeAssistantContracts.API.Files.Request.GetQuery` (struct)
- `PineconeAssistantContracts.API.Files.Request.ListQuery` (struct)
- `PineconeAssistantContracts.API.Files.Request.Replace` (struct)
- `PineconeAssistantContracts.API.Files.Request.Replace.Values` (struct)
- `PineconeAssistantContracts.API.Files.Request.ReplaceQuery` (struct)
- `PineconeAssistantContracts.API.Files.Request.Upload` (struct)
- `PineconeAssistantContracts.API.Files.Request.Upload.Values` (struct)
- `PineconeAssistantContracts.API.Files.Request.UploadQuery` (struct)
- `PineconeAssistantContracts.API.Interface` (protocol)
- `PineconeAssistantContracts.API.Operations` (struct)
- `PineconeAssistantContracts.API.Operations.Interface` (protocol)
- `PineconeAssistantContracts.API.Operations.Request` (enum)
- `PineconeAssistantContracts.API.Operations.Request.ListQuery` (struct)

### Pinecone_Assistant_Types

- `44` (generated declarations)

### Pinecone_Evaluation

- `Pinecone.Evaluation.API` (typealias)
- `Pinecone.Evaluation.Path` (struct)
- `Pinecone.Evaluation.Path.Evaluation` (struct)
- `Pinecone.Evaluation.Path.Evaluation.Metrics` (struct)
- `Pinecone.Evaluation.Path.Evaluation.Metrics.Alignment` (struct)
- `PineconeEvaluationContracts` (enum)
- `PineconeEvaluationContracts.API` (struct)
- `PineconeEvaluationContracts.API.Evaluation` (struct)
- `PineconeEvaluationContracts.API.Evaluation.Interface` (protocol)
- `PineconeEvaluationContracts.API.Evaluation.Metrics` (struct)
- `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment` (struct)
- `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Interface` (protocol)
- `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request` (enum)
- `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request.Create` (struct)
- `PineconeEvaluationContracts.API.Evaluation.Metrics.Interface` (protocol)
- `PineconeEvaluationContracts.API.Interface` (protocol)

### Pinecone_Evaluation_Types

- `8` (generated declarations)

### Pinecone_Index

- `Pinecone.Index.API` (typealias)
- `Pinecone.Index.Path` (struct)
- `Pinecone.Index.Path.Alias` (struct)
- `Pinecone.Index.Path.Bulk` (struct)
- `Pinecone.Index.Path.Bulk.Imports` (struct)
- `Pinecone.Index.Path.Bulk.Imports.Item` (struct)
- `Pinecone.Index.Path.DescribeIndexStats` (struct)
- `Pinecone.Index.Path.Namespace` (struct)
- `Pinecone.Index.Path.Namespace.Documents` (struct)
- `Pinecone.Index.Path.Namespace.Documents.Delete` (struct)
- `Pinecone.Index.Path.Namespace.Documents.Fetch` (struct)
- `Pinecone.Index.Path.Namespace.Documents.List` (struct)
- `Pinecone.Index.Path.Namespace.Documents.Search` (struct)
- `Pinecone.Index.Path.Namespace.Documents.Update` (struct)
- `Pinecone.Index.Path.Namespace.Documents.Upsert` (struct)
- `Pinecone.Index.Path.NamespaceAliases` (struct)
- `Pinecone.Index.Path.Namespaces` (struct)
- `Pinecone.Index.Path.Query` (struct)
- `Pinecone.Index.Path.Records` (struct)
- `Pinecone.Index.Path.Records.Namespace` (struct)
- `Pinecone.Index.Path.Records.Namespaces` (struct)
- `Pinecone.Index.Path.Vectors` (struct)
- `Pinecone.Index.Path.Vectors.Delete` (struct)
- `Pinecone.Index.Path.Vectors.Fetch` (struct)
- `Pinecone.Index.Path.Vectors.FetchByMetadata` (struct)
- `Pinecone.Index.Path.Vectors.List` (struct)
- `Pinecone.Index.Path.Vectors.Update` (struct)
- `Pinecone.Index.Path.Vectors.Upsert` (struct)
- `PineconeIndexContracts` (enum)
- `PineconeIndexContracts.API` (struct)
- `PineconeIndexContracts.API.Bulk` (struct)
- `PineconeIndexContracts.API.Bulk.Imports` (struct)
- `PineconeIndexContracts.API.Bulk.Imports.Interface` (protocol)
- `PineconeIndexContracts.API.Bulk.Imports.Request` (enum)
- `PineconeIndexContracts.API.Bulk.Imports.Request.Create` (struct)
- `PineconeIndexContracts.API.Bulk.Imports.Request.ListQuery` (struct)
- `PineconeIndexContracts.API.Bulk.Interface` (protocol)
- `PineconeIndexContracts.API.DescribeIndexStats` (struct)
- `PineconeIndexContracts.API.DescribeIndexStats.Interface` (protocol)
- `PineconeIndexContracts.API.DescribeIndexStats.Request` (enum)
- `PineconeIndexContracts.API.DescribeIndexStats.Request.Get` (struct)
- `PineconeIndexContracts.API.Interface` (protocol)
- `PineconeIndexContracts.API.NamespaceAliases` (struct)
- `PineconeIndexContracts.API.NamespaceAliases.Interface` (protocol)
- `PineconeIndexContracts.API.NamespaceAliases.Request` (enum)
- `PineconeIndexContracts.API.NamespaceAliases.Request.Create` (struct)
- `PineconeIndexContracts.API.NamespaceAliases.Request.ListQuery` (struct)
- `PineconeIndexContracts.API.NamespaceAliases.Request.Update` (struct)
- `PineconeIndexContracts.API.Namespaces` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Delete` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Delete.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.Delete.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.Delete.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Fetch` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Fetch.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.List` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.List.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.List.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.List.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Search` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Search.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.Search.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.Search.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Update` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Update.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.Update.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.Update.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Upsert` (struct)
- `PineconeIndexContracts.API.Namespaces.Documents.Upsert.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Interface` (protocol)
- `PineconeIndexContracts.API.Namespaces.Request` (enum)
- `PineconeIndexContracts.API.Namespaces.Request.Create` (struct)
- `PineconeIndexContracts.API.Namespaces.Request.ListQuery` (struct)
- `PineconeIndexContracts.API.Query` (struct)
- `PineconeIndexContracts.API.Query.Interface` (protocol)
- `PineconeIndexContracts.API.Query.Request` (enum)
- `PineconeIndexContracts.API.Query.Request.Create` (struct)
- `PineconeIndexContracts.API.Records` (struct)
- `PineconeIndexContracts.API.Records.Interface` (protocol)
- `PineconeIndexContracts.API.Records.Namespaces` (struct)
- `PineconeIndexContracts.API.Records.Namespaces.Interface` (protocol)
- `PineconeIndexContracts.API.Records.Namespaces.Request` (enum)
- `PineconeIndexContracts.API.Records.Namespaces.Request.Search` (struct)
- `PineconeIndexContracts.API.Records.Namespaces.Request.Search.Query` (struct)
- `PineconeIndexContracts.API.Records.Namespaces.Request.Search.Rerank` (struct)
- `PineconeIndexContracts.API.Vectors` (struct)
- `PineconeIndexContracts.API.Vectors.Delete` (struct)
- `PineconeIndexContracts.API.Vectors.Delete.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.Delete.Request` (enum)
- `PineconeIndexContracts.API.Vectors.Delete.Request.Create` (struct)
- `PineconeIndexContracts.API.Vectors.Fetch` (struct)
- `PineconeIndexContracts.API.Vectors.Fetch.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.Fetch.Request` (enum)
- `PineconeIndexContracts.API.Vectors.Fetch.Request.GetQuery` (struct)
- `PineconeIndexContracts.API.Vectors.FetchByMetadata` (struct)
- `PineconeIndexContracts.API.Vectors.FetchByMetadata.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.FetchByMetadata.Request` (enum)
- `PineconeIndexContracts.API.Vectors.FetchByMetadata.Request.Create` (struct)
- `PineconeIndexContracts.API.Vectors.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.List` (struct)
- `PineconeIndexContracts.API.Vectors.List.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.List.Request` (enum)
- `PineconeIndexContracts.API.Vectors.List.Request.GetQuery` (struct)
- `PineconeIndexContracts.API.Vectors.Update` (struct)
- `PineconeIndexContracts.API.Vectors.Update.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.Update.Request` (enum)
- `PineconeIndexContracts.API.Vectors.Update.Request.Create` (struct)
- `PineconeIndexContracts.API.Vectors.Upsert` (struct)
- `PineconeIndexContracts.API.Vectors.Upsert.Interface` (protocol)
- `PineconeIndexContracts.API.Vectors.Upsert.Request` (enum)
- `PineconeIndexContracts.API.Vectors.Upsert.Request.Create` (struct)

### Pinecone_Index_Types

- `74` (generated declarations)

### Pinecone_Nexus

- `Pinecone.Nexus.API` (typealias)
- `Pinecone.Nexus.Path` (struct)
- `Pinecone.Nexus.Path.Auth` (struct)
- `Pinecone.Nexus.Path.Auth.Login` (struct)
- `Pinecone.Nexus.Path.Connector` (struct)
- `Pinecone.Nexus.Path.Connector.Items` (struct)
- `Pinecone.Nexus.Path.Connectors` (struct)
- `Pinecone.Nexus.Path.Connectors.Keys` (struct)
- `Pinecone.Nexus.Path.Connectors.Keys.Item` (struct)
- `Pinecone.Nexus.Path.Connectors.Oauth` (struct)
- `Pinecone.Nexus.Path.Connectors.Oauth.Item` (struct)
- `Pinecone.Nexus.Path.Connectors.Oauth.Item.Start` (struct)
- `Pinecone.Nexus.Path.Context` (struct)
- `Pinecone.Nexus.Path.Context.Connector` (struct)
- `Pinecone.Nexus.Path.Context.Connectors` (struct)
- `Pinecone.Nexus.Path.Context.Curate` (struct)
- `Pinecone.Nexus.Path.Context.Curate.DeleteSources` (struct)
- `Pinecone.Nexus.Path.Context.Import` (struct)
- `Pinecone.Nexus.Path.Context.Import.Upload` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge.List` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge.List.Item` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge.Read` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge.Read.Item` (struct)
- `Pinecone.Nexus.Path.Context.Knowledge.Stats` (struct)
- `Pinecone.Nexus.Path.Context.Manifest` (struct)
- `Pinecone.Nexus.Path.Context.Source` (struct)
- `Pinecone.Nexus.Path.Context.Source.Delete` (struct)
- `Pinecone.Nexus.Path.Context.Source.Delete.Item` (struct)
- `Pinecone.Nexus.Path.Context.Source.List` (struct)
- `Pinecone.Nexus.Path.Context.Source.List.Item` (struct)
- `Pinecone.Nexus.Path.Context.Source.Manifest` (struct)
- `Pinecone.Nexus.Path.Context.Source.Read` (struct)
- `Pinecone.Nexus.Path.Context.Source.Read.Item` (struct)
- `Pinecone.Nexus.Path.Context.Source.Stats` (struct)
- `Pinecone.Nexus.Path.Context.SourceMetadata` (struct)
- `Pinecone.Nexus.Path.Context.SourceMetadataFields` (struct)
- `Pinecone.Nexus.Path.Context.SourceMetadataStep` (struct)
- `Pinecone.Nexus.Path.Context.Tasks` (struct)
- `Pinecone.Nexus.Path.Context.Tasks.Stats` (struct)
- `Pinecone.Nexus.Path.Contexts` (struct)
- `Pinecone.Nexus.Path.Manifest` (struct)
- `Pinecone.Nexus.Path.Manifest.Templates` (struct)
- `Pinecone.Nexus.Path.Models` (struct)
- `Pinecone.Nexus.Path.Project` (struct)
- `Pinecone.Nexus.Path.Queries` (struct)
- `Pinecone.Nexus.Path.Queries.Item` (struct)
- `Pinecone.Nexus.Path.Queries.Item.Events` (struct)
- `Pinecone.Nexus.Path.Queries.Item.Trace` (struct)
- `Pinecone.Nexus.Path.Query` (struct)
- `Pinecone.Nexus.Path.Session` (struct)
- `Pinecone.Nexus.Path.Sessions` (struct)
- `Pinecone.Nexus.Path.Stats` (struct)
- `Pinecone.Nexus.Path.Task` (struct)
- `Pinecone.Nexus.Path.Task.Files` (struct)
- `Pinecone.Nexus.Path.Task.Files.Delete` (struct)
- `Pinecone.Nexus.Path.Task.Files.Delete.Item` (struct)
- `Pinecone.Nexus.Path.Task.Files.List` (struct)
- `Pinecone.Nexus.Path.Task.Files.List.Item` (struct)
- `Pinecone.Nexus.Path.Task.Files.Metadata` (struct)
- `Pinecone.Nexus.Path.Task.Files.Metadata.Item` (struct)
- `Pinecone.Nexus.Path.Task.Files.Read` (struct)
- `Pinecone.Nexus.Path.Task.Files.Read.Item` (struct)
- `Pinecone.Nexus.Path.Tasks` (struct)
- `PineconeNexusContracts` (enum)
- `PineconeNexusContracts.API` (struct)
- `PineconeNexusContracts.API.Auth` (struct)
- `PineconeNexusContracts.API.Auth.Interface` (protocol)
- `PineconeNexusContracts.API.Auth.Login` (struct)
- `PineconeNexusContracts.API.Auth.Login.Interface` (protocol)
- `PineconeNexusContracts.API.Auth.Login.Request` (enum)
- `PineconeNexusContracts.API.Auth.Login.Request.Create` (struct)
- `PineconeNexusContracts.API.Connectors` (struct)
- `PineconeNexusContracts.API.Connectors.Interface` (protocol)
- `PineconeNexusContracts.API.Connectors.Items` (struct)
- `PineconeNexusContracts.API.Connectors.Items.Interface` (protocol)
- `PineconeNexusContracts.API.Connectors.Items.Request` (enum)
- `PineconeNexusContracts.API.Connectors.Items.Request.GetQuery` (struct)
- `PineconeNexusContracts.API.Connectors.Keys` (struct)
- `PineconeNexusContracts.API.Connectors.Keys.Interface` (protocol)
- `PineconeNexusContracts.API.Connectors.Keys.Request` (enum)
- `PineconeNexusContracts.API.Connectors.Keys.Request.Create` (struct)
- `PineconeNexusContracts.API.Connectors.Oauth` (struct)
- `PineconeNexusContracts.API.Connectors.Oauth.Interface` (protocol)
- `PineconeNexusContracts.API.Connectors.Oauth.Start` (struct)
- `PineconeNexusContracts.API.Connectors.Oauth.Start.Interface` (protocol)
- `PineconeNexusContracts.API.Connectors.Oauth.Start.Request` (enum)
- `PineconeNexusContracts.API.Connectors.Oauth.Start.Request.GetQuery` (struct)
- `PineconeNexusContracts.API.Connectors.Request` (enum)
- `PineconeNexusContracts.API.Connectors.Request.ListQuery` (struct)
- `PineconeNexusContracts.API.Contexts` (struct)
- `PineconeNexusContracts.API.Contexts.Connectors` (struct)
- `PineconeNexusContracts.API.Contexts.Connectors.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Connectors.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Connectors.Request.Replace` (struct)
- `PineconeNexusContracts.API.Contexts.Curate` (struct)
- `PineconeNexusContracts.API.Contexts.Curate.DeleteSources` (struct)
- `PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request.Create` (struct)
- `PineconeNexusContracts.API.Contexts.Curate.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Curate.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Curate.Request.Create` (struct)
- `PineconeNexusContracts.API.Contexts.Import` (struct)
- `PineconeNexusContracts.API.Contexts.Import.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Import.RequestValues` (enum)
- `PineconeNexusContracts.API.Contexts.Import.RequestValues.CallAsFunction` (struct)
- `PineconeNexusContracts.API.Contexts.Import.Upload` (struct)
- `PineconeNexusContracts.API.Contexts.Import.Upload.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Import.Upload.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Import.Upload.Request.Create` (struct)
- `PineconeNexusContracts.API.Contexts.Import.Upload.Request.Create.Values` (struct)
- `PineconeNexusContracts.API.Contexts.Import.Upload.Request.CreateQuery` (struct)
- `PineconeNexusContracts.API.Contexts.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Knowledge` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Knowledge.List` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.List.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Knowledge.List.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugPathQuery` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugQuery` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.Read` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.Read.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Knowledge.Stats` (struct)
- `PineconeNexusContracts.API.Contexts.Knowledge.Stats.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Manifest` (struct)
- `PineconeNexusContracts.API.Contexts.Manifest.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Request.Create` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Create.Manifest` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Explore` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Optimize` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Profile` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Profile.Manifest` (struct)
- `PineconeNexusContracts.API.Contexts.Request.Replace` (struct)
- `PineconeNexusContracts.API.Contexts.Request.SourceMetadataSearch` (struct)
- `PineconeNexusContracts.API.Contexts.Source` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Delete` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Delete.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Source.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Source.List` (struct)
- `PineconeNexusContracts.API.Contexts.Source.List.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Source.List.Request` (enum)
- `PineconeNexusContracts.API.Contexts.Source.List.Request.ListSlugPathQuery` (struct)
- `PineconeNexusContracts.API.Contexts.Source.List.Request.ListSlugQuery` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Manifest` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Manifest.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Source.Read` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Read.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Source.Stats` (struct)
- `PineconeNexusContracts.API.Contexts.Source.Stats.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.SourceMetadata` (struct)
- `PineconeNexusContracts.API.Contexts.SourceMetadata.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.SourceMetadata.Reply` (enum)
- `PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders` (struct)
- `PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders.Values` (struct)
- `PineconeNexusContracts.API.Contexts.SourceMetadataFields` (struct)
- `PineconeNexusContracts.API.Contexts.SourceMetadataFields.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Tasks` (struct)
- `PineconeNexusContracts.API.Contexts.Tasks.Interface` (protocol)
- `PineconeNexusContracts.API.Contexts.Tasks.Stats` (struct)
- `PineconeNexusContracts.API.Contexts.Tasks.Stats.Interface` (protocol)
- `PineconeNexusContracts.API.Interface` (protocol)
- `PineconeNexusContracts.API.Manifest` (struct)
- `PineconeNexusContracts.API.Manifest.Interface` (protocol)
- `PineconeNexusContracts.API.Manifest.Templates` (struct)
- `PineconeNexusContracts.API.Manifest.Templates.Interface` (protocol)
- `PineconeNexusContracts.API.Models` (struct)
- `PineconeNexusContracts.API.Models.Interface` (protocol)
- `PineconeNexusContracts.API.Project` (struct)
- `PineconeNexusContracts.API.Project.Interface` (protocol)
- `PineconeNexusContracts.API.Queries` (struct)
- `PineconeNexusContracts.API.Queries.Events` (struct)
- `PineconeNexusContracts.API.Queries.Events.Get.Part` (typealias)
- `PineconeNexusContracts.API.Queries.Events.Interface` (protocol)
- `PineconeNexusContracts.API.Queries.Events.Request` (enum)
- `PineconeNexusContracts.API.Queries.Events.Request.GetHeaders` (struct)
- `PineconeNexusContracts.API.Queries.Events.Request.GetHeaders.Values` (struct)
- `PineconeNexusContracts.API.Queries.Interface` (protocol)
- `PineconeNexusContracts.API.Queries.Request` (enum)
- `PineconeNexusContracts.API.Queries.Request.Feedback` (struct)
- `PineconeNexusContracts.API.Queries.Trace` (struct)
- `PineconeNexusContracts.API.Queries.Trace.Interface` (protocol)
- `PineconeNexusContracts.API.Query` (struct)
- `PineconeNexusContracts.API.Query.CreateStream.Part` (typealias)
- `PineconeNexusContracts.API.Query.Interface` (protocol)
- `PineconeNexusContracts.API.Query.Request` (enum)
- `PineconeNexusContracts.API.Query.Request.Create` (struct)
- `PineconeNexusContracts.API.Sessions` (struct)
- `PineconeNexusContracts.API.Sessions.Interface` (protocol)
- `PineconeNexusContracts.API.Sessions.Request` (enum)
- `PineconeNexusContracts.API.Sessions.Request.ListQuery` (struct)
- `PineconeNexusContracts.API.Stats` (struct)
- `PineconeNexusContracts.API.Stats.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks` (struct)
- `PineconeNexusContracts.API.Tasks.Files` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Delete` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Delete.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Files.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Files.List` (struct)
- `PineconeNexusContracts.API.Tasks.Files.List.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Files.List.Request` (enum)
- `PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdPathQuery` (struct)
- `PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdQuery` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Metadata` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Metadata.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Files.Read` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Read.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Files.Read.Reply` (enum)
- `PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders` (struct)
- `PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders.Values` (struct)
- `PineconeNexusContracts.API.Tasks.Interface` (protocol)
- `PineconeNexusContracts.API.Tasks.Request` (enum)
- `PineconeNexusContracts.API.Tasks.Request.Delete` (struct)
- `PineconeNexusContracts.API.Tasks.Request.GetQuery` (struct)
- `PineconeNexusContracts.API.Tasks.Request.ListQuery` (struct)

### Pinecone_Nexus_Types

- `166` (generated declarations)

### Pinecone_Test_Support

- `PineconeAssistantContracts.API.Laws` (enum)
- `PineconeContracts.API.Laws` (enum)
- `PineconeEvaluationContracts.API.Laws` (enum)
- `PineconeIndexContracts.API.Laws` (enum)
- `PineconeNexusContracts.API.Laws` (enum)

### Pinecone_Types

- `137` (generated declarations)

## Operations

### `PineconeAssistantContracts.API.Chat`

- `createStream(assistantName:_:)`: `POST /chat/{assistantName}`
- `create(assistantName:_:)`: `POST /chat/{assistantName}`
- `context(assistantName:_:)`: `POST /chat/{assistantName}/context`

### `PineconeAssistantContracts.API.Chat.Chat.Completions`

- `createStream(assistantName:_:)`: `POST /chat/{assistantName}/chat/completions`
- `create(assistantName:_:)`: `POST /chat/{assistantName}/chat/completions`

### `PineconeAssistantContracts.API.Files`

- `list(assistantName:_:)`: `GET /files/{assistantName}`
- `upload(assistantName:_:_:)`: `POST /files/{assistantName}`
- `get(assistantName:assistantFileId:_:)`: `GET /files/{assistantName}/{assistantFileId}`
- `replace(assistantName:assistantFileId:_:_:)`: `PUT /files/{assistantName}/{assistantFileId}`
- `delete(assistantName:assistantFileId:)`: `DELETE /files/{assistantName}/{assistantFileId}`

### `PineconeAssistantContracts.API.Operations`

- `list(assistantName:_:)`: `GET /operations/{assistantName}`
- `get(assistantName:operationId:)`: `GET /operations/{assistantName}/{operationId}`

### `PineconeContracts.API.Admin.ApiKeys`

- `get(apiKeyId:)`: `GET /admin/api-keys/{apiKeyId}`
- `update(apiKeyId:_:)`: `PATCH /admin/api-keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /admin/api-keys/{apiKeyId}`

### `PineconeContracts.API.Admin.CostUsageExports`

- `list(_:)`: `GET /admin/cost-usage-exports`
- `create(_:)`: `POST /admin/cost-usage-exports`
- `get(costUsageExportId:)`: `GET /admin/cost-usage-exports/{costUsageExportId}`

### `PineconeContracts.API.Admin.Invites`

- `list(_:)`: `GET /admin/invites`
- `create(_:)`: `POST /admin/invites`
- `get(inviteId:)`: `GET /admin/invites/{inviteId}`
- `delete(inviteId:)`: `DELETE /admin/invites/{inviteId}`
- `resend(inviteId:)`: `POST /admin/invites/{inviteId}/resend`

### `PineconeContracts.API.Admin.Organizations`

- `list()`: `GET /admin/organizations`
- `get(organizationId:)`: `GET /admin/organizations/{organizationId}`
- `update(organizationId:_:)`: `PATCH /admin/organizations/{organizationId}`
- `delete(organizationId:)`: `DELETE /admin/organizations/{organizationId}`

### `PineconeContracts.API.Admin.Projects`

- `list()`: `GET /admin/projects`
- `create(_:)`: `POST /admin/projects`
- `get(projectId:)`: `GET /admin/projects/{projectId}`
- `update(projectId:_:)`: `PATCH /admin/projects/{projectId}`
- `delete(projectId:)`: `DELETE /admin/projects/{projectId}`

### `PineconeContracts.API.Admin.Projects.ApiKeys`

- `list(projectId:)`: `GET /admin/projects/{projectId}/api-keys`
- `create(projectId:_:)`: `POST /admin/projects/{projectId}/api-keys`

### `PineconeContracts.API.Admin.RoleBindings`

- `list(_:)`: `GET /admin/role-bindings`
- `create(_:)`: `POST /admin/role-bindings`
- `get(roleBindingId:)`: `GET /admin/role-bindings/{roleBindingId}`
- `delete(roleBindingId:)`: `DELETE /admin/role-bindings/{roleBindingId}`

### `PineconeContracts.API.Admin.ServiceAccounts`

- `list(_:)`: `GET /admin/service-accounts`
- `create(_:)`: `POST /admin/service-accounts`
- `get(serviceAccountId:)`: `GET /admin/service-accounts/{serviceAccountId}`
- `update(serviceAccountId:_:)`: `PATCH /admin/service-accounts/{serviceAccountId}`
- `delete(serviceAccountId:)`: `DELETE /admin/service-accounts/{serviceAccountId}`
- `rotateSecret(serviceAccountId:)`: `POST /admin/service-accounts/{serviceAccountId}/rotate-secret`

### `PineconeContracts.API.Admin.Users`

- `list(_:)`: `GET /admin/users`
- `get(userId:)`: `GET /admin/users/{userId}`
- `delete(userId:)`: `DELETE /admin/users/{userId}`

### `PineconeContracts.API.Assistants`

- `list(_:)`: `GET /assistant/assistants`
- `create(_:)`: `POST /assistant/assistants`
- `get(assistantName:)`: `GET /assistant/assistants/{assistantName}`
- `update(assistantName:_:)`: `PATCH /assistant/assistants/{assistantName}`
- `delete(assistantName:)`: `DELETE /assistant/assistants/{assistantName}`

### `PineconeContracts.API.BackupSchedules`

- `get(scheduleId:)`: `GET /backup-schedules/{scheduleId}`
- `update(scheduleId:_:)`: `PATCH /backup-schedules/{scheduleId}`
- `delete(scheduleId:)`: `DELETE /backup-schedules/{scheduleId}`

### `PineconeContracts.API.BackupSchedules.History`

- `list(scheduleId:_:)`: `GET /backup-schedules/{scheduleId}/history`

### `PineconeContracts.API.Backups`

- `list(_:)`: `GET /backups`
- `get(backupId:)`: `GET /backups/{backupId}`
- `delete(backupId:)`: `DELETE /backups/{backupId}`
- `createIndex(backupId:_:)`: `POST /backups/{backupId}/create-index`

### `PineconeContracts.API.Collections`

- `list()`: `GET /collections`
- `create(_:)`: `POST /collections`
- `get(collectionName:)`: `GET /collections/{collectionName}`
- `delete(collectionName:)`: `DELETE /collections/{collectionName}`

### `PineconeContracts.API.ConversionJobs`

- `list(_:)`: `GET /conversion-jobs`
- `get(jobId:)`: `GET /conversion-jobs/{jobId}`
- `cancel(jobId:)`: `POST /conversion-jobs/{jobId}/cancel`

### `PineconeContracts.API.EmbedValue`

- `create(_:)`: `POST /embed`

### `PineconeContracts.API.Indexes`

- `list()`: `GET /indexes`
- `create(_:)`: `POST /indexes`
- `get(indexName:)`: `GET /indexes/{indexName}`
- `update(indexName:_:)`: `PATCH /indexes/{indexName}`
- `delete(indexName:)`: `DELETE /indexes/{indexName}`
- `convert(indexName:_:)`: `POST /indexes/{indexName}/convert`

### `PineconeContracts.API.Indexes.BackupSchedules`

- `list(indexName:_:)`: `GET /indexes/{indexName}/backup-schedules`
- `create(indexName:_:)`: `POST /indexes/{indexName}/backup-schedules`

### `PineconeContracts.API.Indexes.Backups`

- `list(indexName:_:)`: `GET /indexes/{indexName}/backups`
- `create(indexName:_:)`: `POST /indexes/{indexName}/backups`

### `PineconeContracts.API.Indexes.CreateForModel`

- `create(_:)`: `POST /indexes/create-for-model`

### `PineconeContracts.API.Models`

- `list(_:)`: `GET /models`
- `get(modelName:)`: `GET /models/{modelName}`

### `PineconeContracts.API.Oauth.Token`

- `create(_:)`: `POST https://login.pinecone.io/oauth/token`

### `PineconeContracts.API.Prometheus.Projects.Metrics.Discover`

- `list(projectId:)`: `GET /prometheus/projects/{projectId}/metrics/discover`

### `PineconeContracts.API.Rerank`

- `create(_:)`: `POST /rerank`

### `PineconeContracts.API.RestoreJobs`

- `list(_:)`: `GET /restore-jobs`
- `get(jobId:)`: `GET /restore-jobs/{jobId}`

### `PineconeContracts.API.Workspaces`

- `list(_:)`: `GET /workspaces`
- `create(_:)`: `POST /workspaces`
- `get(workspaceName:)`: `GET /workspaces/{workspaceName}`
- `delete(workspaceName:)`: `DELETE /workspaces/{workspaceName}`

### `PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment`

- `create(_:)`: `POST /assistant/evaluation/metrics/alignment`

### `PineconeIndexContracts.API.Bulk.Imports`

- `list(_:)`: `GET /bulk/imports`
- `create(_:)`: `POST /bulk/imports`
- `get(id:)`: `GET /bulk/imports/{id}`
- `delete(id:)`: `DELETE /bulk/imports/{id}`

### `PineconeIndexContracts.API.DescribeIndexStats`

- `get(_:)`: `POST /describe_index_stats`

### `PineconeIndexContracts.API.NamespaceAliases`

- `list(_:)`: `GET /namespace-aliases`
- `create(_:)`: `POST /namespace-aliases`
- `get(aliasName:)`: `GET /namespace-aliases/{aliasName}`
- `update(aliasName:_:)`: `PATCH /namespace-aliases/{aliasName}`
- `delete(aliasName:)`: `DELETE /namespace-aliases/{aliasName}`

### `PineconeIndexContracts.API.Namespaces`

- `list(_:)`: `GET /namespaces`
- `create(_:)`: `POST /namespaces`
- `get(namespace:)`: `GET /namespaces/{namespace}`
- `delete(namespace:)`: `DELETE /namespaces/{namespace}`

### `PineconeIndexContracts.API.Namespaces.Documents.Delete`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/delete`

### `PineconeIndexContracts.API.Namespaces.Documents.Fetch`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/fetch`

### `PineconeIndexContracts.API.Namespaces.Documents.List`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/list`

### `PineconeIndexContracts.API.Namespaces.Documents.Search`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/search`

### `PineconeIndexContracts.API.Namespaces.Documents.Update`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/update`

### `PineconeIndexContracts.API.Namespaces.Documents.Upsert`

- `create(namespace:_:)`: `POST /namespaces/{namespace}/documents/upsert`

### `PineconeIndexContracts.API.Query`

- `create(_:)`: `POST /query`

### `PineconeIndexContracts.API.Records.Namespaces`

- `upsert(namespace:_:)`: `POST /records/namespaces/{namespace}/upsert`
- `search(namespace:_:)`: `POST /records/namespaces/{namespace}/search`

### `PineconeIndexContracts.API.Vectors.Delete`

- `create(_:)`: `POST /vectors/delete`

### `PineconeIndexContracts.API.Vectors.Fetch`

- `get(_:)`: `GET /vectors/fetch`

### `PineconeIndexContracts.API.Vectors.FetchByMetadata`

- `create(_:)`: `POST /vectors/fetch_by_metadata`

### `PineconeIndexContracts.API.Vectors.List`

- `get(_:)`: `GET /vectors/list`

### `PineconeIndexContracts.API.Vectors.Update`

- `create(_:)`: `POST /vectors/update`

### `PineconeIndexContracts.API.Vectors.Upsert`

- `create(_:)`: `POST /vectors/upsert`

### `PineconeNexusContracts.API.Auth`

- `get()`: `GET /api/auth`

### `PineconeNexusContracts.API.Auth.Login`

- `create(_:)`: `POST /api/auth/login`

### `PineconeNexusContracts.API.Connectors`

- `list(_:)`: `GET /api/connectors`
- `get(id:)`: `GET /api/connectors/{id}`
- `delete(id:)`: `DELETE /api/connectors/{id}`

### `PineconeNexusContracts.API.Connectors.Items`

- `get(id:_:)`: `GET /api/connectors/{id}/items`

### `PineconeNexusContracts.API.Connectors.Keys`

- `create(provider:_:)`: `POST /api/connectors/keys/{provider}`

### `PineconeNexusContracts.API.Connectors.Oauth.Start`

- `get(provider:_:)`: `GET /api/connectors/oauth/{provider}/start`

### `PineconeNexusContracts.API.Contexts`

- `list()`: `GET /api/contexts`
- `create(_:)`: `POST /api/contexts`
- `get(slug:)`: `GET /api/contexts/{slug}`
- `replace(slug:_:)`: `PUT /api/contexts/{slug}`
- `delete(slug:)`: `DELETE /api/contexts/{slug}`
- `optimize(slug:_:)`: `POST /api/contexts/{slug}/optimize`
- `explore(slug:_:)`: `POST /api/contexts/{slug}/explore`
- `profile(slug:_:)`: `POST /api/contexts/{slug}/profile`
- `sourceMetadataSearch(slug:_:)`: `POST /api/contexts/{slug}/source-metadata-search`

### `PineconeNexusContracts.API.Contexts.Connectors`

- `list(slug:)`: `GET /api/contexts/{slug}/connectors`
- `replace(slug:connectorId:_:)`: `PUT /api/contexts/{slug}/connectors/{connectorId}`

### `PineconeNexusContracts.API.Contexts.Curate`

- `get(slug:)`: `GET /api/contexts/{slug}/curate`
- `create(slug:_:)`: `POST /api/contexts/{slug}/curate`

### `PineconeNexusContracts.API.Contexts.Curate.DeleteSources`

- `create(slug:_:)`: `POST /api/contexts/{slug}/curate/delete-sources`

### `PineconeNexusContracts.API.Contexts.Import`

- `callAsFunction(slug:_:)`: `POST /api/contexts/{slug}/import`

### `PineconeNexusContracts.API.Contexts.Import.Upload`

- `create(slug:_:_:)`: `POST /api/contexts/{slug}/import/upload`

### `PineconeNexusContracts.API.Contexts.Knowledge.List`

- `list(slug:_:)`: `GET /api/contexts/{slug}/knowledge/list`
- `list(slug:path:_:)`: `GET /api/contexts/{slug}/knowledge/list/{path}`

### `PineconeNexusContracts.API.Contexts.Knowledge.Read`

- `get(slug:path:)`: `GET /api/contexts/{slug}/knowledge/read/{path}`

### `PineconeNexusContracts.API.Contexts.Knowledge.Stats`

- `get(slug:)`: `GET /api/contexts/{slug}/knowledge/stats`

### `PineconeNexusContracts.API.Contexts.Manifest`

- `get(slug:)`: `GET /api/contexts/{slug}/manifest`

### `PineconeNexusContracts.API.Contexts.Source.Delete`

- `delete(slug:path:)`: `DELETE /api/contexts/{slug}/source/delete/{path}`

### `PineconeNexusContracts.API.Contexts.Source.List`

- `list(slug:_:)`: `GET /api/contexts/{slug}/source/list`
- `list(slug:path:_:)`: `GET /api/contexts/{slug}/source/list/{path}`

### `PineconeNexusContracts.API.Contexts.Source.Manifest`

- `get(slug:)`: `GET /api/contexts/{slug}/source/manifest`

### `PineconeNexusContracts.API.Contexts.Source.Read`

- `get(slug:path:)`: `GET /api/contexts/{slug}/source/read/{path}`

### `PineconeNexusContracts.API.Contexts.Source.Stats`

- `get(slug:)`: `GET /api/contexts/{slug}/source/stats`

### `PineconeNexusContracts.API.Contexts.SourceMetadata`

- `replace(slug:_:)`: `PUT /api/contexts/{slug}/source-metadata`
- `get(slug:path:)`: `GET /api/contexts/{slug}/source-metadata/{path}`

### `PineconeNexusContracts.API.Contexts.SourceMetadataFields`

- `get(slug:)`: `GET /api/contexts/{slug}/source-metadata-fields`

### `PineconeNexusContracts.API.Contexts.Tasks.Stats`

- `get(slug:)`: `GET /api/contexts/{slug}/tasks/stats`

### `PineconeNexusContracts.API.Manifest.Templates`

- `list()`: `GET /api/manifest/templates`

### `PineconeNexusContracts.API.Models`

- `list()`: `GET /api/models`

### `PineconeNexusContracts.API.Project`

- `get()`: `GET /api/project`

### `PineconeNexusContracts.API.Queries`

- `get(id:)`: `GET /api/queries/{id}`
- `cancel(id:)`: `POST /api/queries/{id}/cancel`
- `feedback(id:_:)`: `POST /api/queries/{id}/feedback`

### `PineconeNexusContracts.API.Queries.Events`

- `get(id:_:)`: `GET /api/queries/{id}/events`

### `PineconeNexusContracts.API.Queries.Trace`

- `get(id:)`: `GET /api/queries/{id}/trace`

### `PineconeNexusContracts.API.Query`

- `createStream(_:)`: `POST /api/query`
- `create(_:)`: `POST /api/query`

### `PineconeNexusContracts.API.Sessions`

- `list(_:)`: `GET /api/sessions`
- `get(id:)`: `GET /api/sessions/{id}`
- `delete(id:)`: `DELETE /api/sessions/{id}`

### `PineconeNexusContracts.API.Stats`

- `get()`: `GET /api/stats`

### `PineconeNexusContracts.API.Tasks`

- `list(_:)`: `GET /api/tasks`
- `get(id:_:)`: `GET /api/tasks/{id}`
- `delete(id:_:)`: `DELETE /api/tasks/{id}`

### `PineconeNexusContracts.API.Tasks.Files.Delete`

- `delete(id:path:)`: `DELETE /api/tasks/{id}/files/delete/{path}`

### `PineconeNexusContracts.API.Tasks.Files.List`

- `list(id:path:_:)`: `GET /api/tasks/{id}/files/list/{path}`
- `list(id:_:)`: `GET /api/tasks/{id}/files/list`

### `PineconeNexusContracts.API.Tasks.Files.Metadata`

- `get(id:path:)`: `GET /api/tasks/{id}/files/metadata/{path}`

### `PineconeNexusContracts.API.Tasks.Files.Read`

- `get(id:path:)`: `GET /api/tasks/{id}/files/read/{path}`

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
