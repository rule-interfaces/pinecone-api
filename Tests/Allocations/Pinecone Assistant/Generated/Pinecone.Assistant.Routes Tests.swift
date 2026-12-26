#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pinecone_Assistant
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PineconeAssistantContracts.API.Files.List.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Files.List.route) }
            Self.record("PineconeAssistantContracts.API.Files.Upload.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Files.Upload.route) }
            Self.record("PineconeAssistantContracts.API.Files.Get.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Files.Get.route) }
            Self.record("PineconeAssistantContracts.API.Files.Replace.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Files.Replace.route) }
            Self.record("PineconeAssistantContracts.API.Files.Delete.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Files.Delete.route) }
            Self.record("PineconeAssistantContracts.API.Operations.List.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Operations.List.route) }
            Self.record("PineconeAssistantContracts.API.Operations.Get.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Operations.Get.route) }
            Self.record("PineconeAssistantContracts.API.Chat.Chat.Completions.Create.route", expected: 3) { Benchmark.consume(PineconeAssistantContracts.API.Chat.Chat.Completions.Create.route) }
            Self.record("PineconeAssistantContracts.API.Chat.Chat.Completions.CreateStream.route", expected: 3) {
                Benchmark.consume(PineconeAssistantContracts.API.Chat.Chat.Completions.CreateStream.route)
            }
            Self.record("PineconeAssistantContracts.API.Chat.Create.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Chat.Create.route) }
            Self.record("PineconeAssistantContracts.API.Chat.CreateStream.route", expected: 2) { Benchmark.consume(PineconeAssistantContracts.API.Chat.CreateStream.route) }
            Self.record("PineconeAssistantContracts.API.Chat.Context.route", expected: 3) { Benchmark.consume(PineconeAssistantContracts.API.Chat.Context.route) }
        }
    }
#endif
