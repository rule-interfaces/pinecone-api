public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentResponse: Hashable, Sendable, JSON.Coded {
        public var metrics: Pinecone.Evaluation.Metrics
        public var reasoning: Pinecone.Evaluation.Reasoning
        public var usage: Pinecone.Evaluation.TokenCounts

        public init(metrics: Pinecone.Evaluation.Metrics, reasoning: Pinecone.Evaluation.Reasoning, usage: Pinecone.Evaluation.TokenCounts) {
            self.metrics = metrics
            self.reasoning = reasoning
            self.usage = usage
        }
    }
}
