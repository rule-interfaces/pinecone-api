public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var evaluatedFacts: [Pinecone.Evaluation.EvaluatedFact]

        public init(evaluatedFacts: [Pinecone.Evaluation.EvaluatedFact]) {
            self.evaluatedFacts = evaluatedFacts
        }
    }
}
