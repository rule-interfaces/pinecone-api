#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Pinecone
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PineconeContracts.API.Indexes.Backups.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.Backups.List.route) }
            Self.record("PineconeContracts.API.Indexes.Backups.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.Backups.Create.route) }
            Self.record("PineconeContracts.API.Indexes.BackupSchedules.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.BackupSchedules.List.route) }
            Self.record("PineconeContracts.API.Indexes.BackupSchedules.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.BackupSchedules.Create.route) }
            Self.record("PineconeContracts.API.Indexes.CreateForModel.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.CreateForModel.Create.route) }
            Self.record("PineconeContracts.API.Indexes.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Indexes.List.route) }
            Self.record("PineconeContracts.API.Indexes.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Indexes.Create.route) }
            Self.record("PineconeContracts.API.Indexes.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Indexes.Get.route) }
            Self.record("PineconeContracts.API.Indexes.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Indexes.Update.route) }
            Self.record("PineconeContracts.API.Indexes.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Indexes.Delete.route) }
            Self.record("PineconeContracts.API.Indexes.Convert.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Indexes.Convert.route) }
            Self.record("PineconeContracts.API.Backups.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Backups.List.route) }
            Self.record("PineconeContracts.API.Backups.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Backups.Get.route) }
            Self.record("PineconeContracts.API.Backups.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Backups.Delete.route) }
            Self.record("PineconeContracts.API.Backups.CreateIndex.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Backups.CreateIndex.route) }
            Self.record("PineconeContracts.API.BackupSchedules.History.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.BackupSchedules.History.List.route) }
            Self.record("PineconeContracts.API.BackupSchedules.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.BackupSchedules.Get.route) }
            Self.record("PineconeContracts.API.BackupSchedules.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.BackupSchedules.Update.route) }
            Self.record("PineconeContracts.API.BackupSchedules.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.BackupSchedules.Delete.route) }
            Self.record("PineconeContracts.API.RestoreJobs.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.RestoreJobs.List.route) }
            Self.record("PineconeContracts.API.RestoreJobs.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.RestoreJobs.Get.route) }
            Self.record("PineconeContracts.API.ConversionJobs.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.ConversionJobs.List.route) }
            Self.record("PineconeContracts.API.ConversionJobs.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.ConversionJobs.Get.route) }
            Self.record("PineconeContracts.API.ConversionJobs.Cancel.route", expected: 3) { Benchmark.consume(PineconeContracts.API.ConversionJobs.Cancel.route) }
            Self.record("PineconeContracts.API.Collections.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Collections.List.route) }
            Self.record("PineconeContracts.API.Collections.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Collections.Create.route) }
            Self.record("PineconeContracts.API.Collections.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Collections.Get.route) }
            Self.record("PineconeContracts.API.Collections.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Collections.Delete.route) }
            Self.record("PineconeContracts.API.Admin.Projects.ApiKeys.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.Projects.ApiKeys.List.route) }
            Self.record("PineconeContracts.API.Admin.Projects.ApiKeys.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.Projects.ApiKeys.Create.route) }
            Self.record("PineconeContracts.API.Admin.Projects.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Projects.List.route) }
            Self.record("PineconeContracts.API.Admin.Projects.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Projects.Create.route) }
            Self.record("PineconeContracts.API.Admin.Projects.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Projects.Get.route) }
            Self.record("PineconeContracts.API.Admin.Projects.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Projects.Update.route) }
            Self.record("PineconeContracts.API.Admin.Projects.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Projects.Delete.route) }
            Self.record("PineconeContracts.API.Admin.Organizations.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Organizations.List.route) }
            Self.record("PineconeContracts.API.Admin.Organizations.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Organizations.Get.route) }
            Self.record("PineconeContracts.API.Admin.Organizations.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Organizations.Update.route) }
            Self.record("PineconeContracts.API.Admin.Organizations.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Organizations.Delete.route) }
            Self.record("PineconeContracts.API.Admin.ApiKeys.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.ApiKeys.Get.route) }
            Self.record("PineconeContracts.API.Admin.ApiKeys.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.ApiKeys.Update.route) }
            Self.record("PineconeContracts.API.Admin.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.ApiKeys.Delete.route) }
            Self.record("PineconeContracts.API.Admin.Users.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Users.List.route) }
            Self.record("PineconeContracts.API.Admin.Users.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Users.Get.route) }
            Self.record("PineconeContracts.API.Admin.Users.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Users.Delete.route) }
            Self.record("PineconeContracts.API.Admin.Invites.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Invites.List.route) }
            Self.record("PineconeContracts.API.Admin.Invites.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Invites.Create.route) }
            Self.record("PineconeContracts.API.Admin.Invites.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Invites.Get.route) }
            Self.record("PineconeContracts.API.Admin.Invites.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.Invites.Delete.route) }
            Self.record("PineconeContracts.API.Admin.Invites.Resend.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.Invites.Resend.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.List.route) }
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.Create.route) }
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.Get.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.Get.route) }
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.Update.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.Update.route) }
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.Delete.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.Delete.route) }
            Self.record("PineconeContracts.API.Admin.ServiceAccounts.RotateSecret.route", expected: 4) { Benchmark.consume(PineconeContracts.API.Admin.ServiceAccounts.RotateSecret.route) }
            Self.record("PineconeContracts.API.Admin.RoleBindings.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.RoleBindings.List.route) }
            Self.record("PineconeContracts.API.Admin.RoleBindings.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.RoleBindings.Create.route) }
            Self.record("PineconeContracts.API.Admin.RoleBindings.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.RoleBindings.Get.route) }
            Self.record("PineconeContracts.API.Admin.RoleBindings.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Admin.RoleBindings.Delete.route) }
            Self.record("PineconeContracts.API.Admin.CostUsageExports.List.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.CostUsageExports.List.route) }
            Self.record("PineconeContracts.API.Admin.CostUsageExports.Create.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.CostUsageExports.Create.route) }
            Self.record("PineconeContracts.API.Admin.CostUsageExports.Get.route", expected: 3) { Benchmark.consume(PineconeContracts.API.Admin.CostUsageExports.Get.route) }
            Self.record("PineconeContracts.API.Assistants.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Assistants.List.route) }
            Self.record("PineconeContracts.API.Assistants.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Assistants.Create.route) }
            Self.record("PineconeContracts.API.Assistants.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Assistants.Get.route) }
            Self.record("PineconeContracts.API.Assistants.Update.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Assistants.Update.route) }
            Self.record("PineconeContracts.API.Assistants.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Assistants.Delete.route) }
            Self.record("PineconeContracts.API.Prometheus.Projects.Metrics.Discover.List.route", expected: 3) {
                Benchmark.consume(PineconeContracts.API.Prometheus.Projects.Metrics.Discover.List.route)
            }
            Self.record("PineconeContracts.API.EmbedValue.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.EmbedValue.Create.route) }
            Self.record("PineconeContracts.API.Rerank.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Rerank.Create.route) }
            Self.record("PineconeContracts.API.Models.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Models.List.route) }
            Self.record("PineconeContracts.API.Models.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Models.Get.route) }
            Self.record("PineconeContracts.API.Workspaces.List.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Workspaces.List.route) }
            Self.record("PineconeContracts.API.Workspaces.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Workspaces.Create.route) }
            Self.record("PineconeContracts.API.Workspaces.Get.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Workspaces.Get.route) }
            Self.record("PineconeContracts.API.Workspaces.Delete.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Workspaces.Delete.route) }
            Self.record("PineconeContracts.API.Oauth.Token.Create.route", expected: 2) { Benchmark.consume(PineconeContracts.API.Oauth.Token.Create.route) }
            Self.record("Pinecone.Joined.Fields.shape", expected: 2) { Benchmark.consume(Pinecone.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Pinecone.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Pinecone.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Pinecone.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Pinecone.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Pinecone.Joined<Swift.Int64> = [1, 2]
                Self.record("Pinecone.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Pinecone.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
