#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pinecone_Nexus
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PineconeNexusContracts.API.Auth.Login.Create.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Auth.Login.Create.route) }
            Self.record("PineconeNexusContracts.API.Auth.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Auth.Get.route) }
            Self.record("PineconeNexusContracts.API.Project.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Project.Get.route) }
            Self.record("PineconeNexusContracts.API.Connectors.Oauth.Start.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Connectors.Oauth.Start.Get.route) }
            Self.record("PineconeNexusContracts.API.Connectors.Keys.Create.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Connectors.Keys.Create.route) }
            Self.record("PineconeNexusContracts.API.Connectors.Items.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Connectors.Items.Get.route) }
            Self.record("PineconeNexusContracts.API.Connectors.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Connectors.List.route) }
            Self.record("PineconeNexusContracts.API.Connectors.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Connectors.Get.route) }
            Self.record("PineconeNexusContracts.API.Connectors.Delete.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Connectors.Delete.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Connectors.List.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Connectors.List.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Connectors.Replace.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Connectors.Replace.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Manifest.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Manifest.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Tasks.Stats.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Tasks.Stats.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Create.route", expected: 3) {
                Benchmark.consume(PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Create.route)
            }
            Self.record("PineconeNexusContracts.API.Contexts.Curate.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Curate.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Curate.Create.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Curate.Create.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Import.Upload.Create.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Import.Upload.Create.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Import.Run.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Import.Run.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.List.ListSlugQuery.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.List.ListSlugQuery.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.List.ListSlugPath.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.List.ListSlugPath.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.Stats.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.Stats.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.Manifest.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.Manifest.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.Read.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.Read.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Source.Delete.Delete.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Source.Delete.Delete.route) }
            Self.record("PineconeNexusContracts.API.Contexts.SourceMetadata.Replace.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.SourceMetadata.Replace.route) }
            Self.record("PineconeNexusContracts.API.Contexts.SourceMetadata.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.SourceMetadata.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.SourceMetadataFields.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.SourceMetadataFields.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugQuery.route", expected: 3) {
                Benchmark.consume(PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugQuery.route)
            }
            Self.record("PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugPath.route", expected: 3) {
                Benchmark.consume(PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugPath.route)
            }
            Self.record("PineconeNexusContracts.API.Contexts.Knowledge.Stats.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Knowledge.Stats.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Knowledge.Read.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Knowledge.Read.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Contexts.List.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Create.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Create.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Get.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Replace.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Replace.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Delete.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Delete.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Optimize.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Optimize.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Explore.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Explore.route) }
            Self.record("PineconeNexusContracts.API.Contexts.Profile.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.Profile.route) }
            Self.record("PineconeNexusContracts.API.Contexts.SourceMetadataSearch.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Contexts.SourceMetadataSearch.route) }
            Self.record("PineconeNexusContracts.API.Query.Create.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Query.Create.route) }
            Self.record("PineconeNexusContracts.API.Query.CreateStream.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Query.CreateStream.route) }
            Self.record("PineconeNexusContracts.API.Queries.Trace.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Queries.Trace.Get.route) }
            Self.record("PineconeNexusContracts.API.Queries.Events.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Queries.Events.Get.route) }
            Self.record("PineconeNexusContracts.API.Queries.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Queries.Get.route) }
            Self.record("PineconeNexusContracts.API.Queries.Cancel.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Queries.Cancel.route) }
            Self.record("PineconeNexusContracts.API.Queries.Feedback.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Queries.Feedback.route) }
            Self.record("PineconeNexusContracts.API.Models.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Models.List.route) }
            Self.record("PineconeNexusContracts.API.Sessions.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Sessions.List.route) }
            Self.record("PineconeNexusContracts.API.Sessions.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Sessions.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("PineconeNexusContracts.API.Sessions.Delete.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Sessions.Delete.route) }
            Self.record("PineconeNexusContracts.API.Stats.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Stats.Get.route) }
            Self.record("PineconeNexusContracts.API.Manifest.Templates.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Manifest.Templates.List.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Files.Read.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Files.Read.Get.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Files.Metadata.Get.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Files.Metadata.Get.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Files.List.ListIdPath.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Files.List.ListIdPath.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Files.List.ListIdQuery.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Files.List.ListIdQuery.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Files.Delete.Delete.route", expected: 3) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Files.Delete.Delete.route) }
            Self.record("PineconeNexusContracts.API.Tasks.List.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Tasks.List.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Get.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Get.route) }
            Self.record("PineconeNexusContracts.API.Tasks.Delete.route", expected: 2) { Benchmark.consume(PineconeNexusContracts.API.Tasks.Delete.route) }
        }
    }
#endif
