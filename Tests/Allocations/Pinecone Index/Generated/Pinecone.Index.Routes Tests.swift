#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pinecone_Index
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PineconeIndexContracts.API.Bulk.Imports.List.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Bulk.Imports.List.route) }
            Self.record("PineconeIndexContracts.API.Bulk.Imports.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Bulk.Imports.Create.route) }
            Self.record("PineconeIndexContracts.API.Bulk.Imports.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Bulk.Imports.Get.route) }
            Self.record("PineconeIndexContracts.API.Bulk.Imports.Delete.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Bulk.Imports.Delete.route) }
            Self.record("PineconeIndexContracts.API.DescribeIndexStats.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.DescribeIndexStats.Get.route) }
            Self.record("PineconeIndexContracts.API.Query.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Query.Create.route) }
            Self.record("PineconeIndexContracts.API.Vectors.Delete.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Vectors.Delete.Create.route) }
            Self.record("PineconeIndexContracts.API.Vectors.Fetch.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Vectors.Fetch.Get.route) }
            Self.record("PineconeIndexContracts.API.Vectors.FetchByMetadata.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Vectors.FetchByMetadata.Create.route) }
            Self.record("PineconeIndexContracts.API.Vectors.List.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Vectors.List.Get.route) }
            Self.record("PineconeIndexContracts.API.Vectors.Update.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Vectors.Update.Create.route) }
            Self.record("PineconeIndexContracts.API.Vectors.Upsert.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Vectors.Upsert.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.Upsert.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.Upsert.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.Search.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.Search.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.Fetch.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.Fetch.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.Delete.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.Delete.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.Update.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.Update.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Documents.List.Create.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Documents.List.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.List.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.List.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Create.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Get.route) }
            Self.record("PineconeIndexContracts.API.Namespaces.Delete.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.Namespaces.Delete.route) }
            Self.record("PineconeIndexContracts.API.NamespaceAliases.List.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.NamespaceAliases.List.route) }
            Self.record("PineconeIndexContracts.API.NamespaceAliases.Create.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.NamespaceAliases.Create.route) }
            Self.record("PineconeIndexContracts.API.NamespaceAliases.Get.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.NamespaceAliases.Get.route) }
            Self.record("PineconeIndexContracts.API.NamespaceAliases.Update.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.NamespaceAliases.Update.route) }
            Self.record("PineconeIndexContracts.API.NamespaceAliases.Delete.route", expected: 2) { Benchmark.consume(PineconeIndexContracts.API.NamespaceAliases.Delete.route) }
            Self.record("PineconeIndexContracts.API.Records.Namespaces.Upsert.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Records.Namespaces.Upsert.route) }
            Self.record("PineconeIndexContracts.API.Records.Namespaces.Search.route", expected: 3) { Benchmark.consume(PineconeIndexContracts.API.Records.Namespaces.Search.route) }
        }
    }
#endif
