public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatedFact: Hashable, Sendable, JSON.Coded {
        public var fact: Pinecone.Evaluation.Fact
        public var entailment: String

        public init(fact: Pinecone.Evaluation.Fact, entailment: String) {
            self.fact = fact
            self.entailment = entailment
        }
    }
}
