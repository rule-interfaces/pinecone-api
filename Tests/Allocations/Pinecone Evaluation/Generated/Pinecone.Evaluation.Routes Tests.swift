#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pinecone_Evaluation
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Create.route", expected: 2) {
                Benchmark.consume(PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Create.route)
            }
        }
    }
#endif
