public import Pinecone_Evaluation_Types

extension Pinecone.Evaluation.Path.Evaluation {
    public struct Metrics: Sendable {
        package let contract: PineconeEvaluationContracts.API
    }
}

extension Pinecone.Evaluation.Path.Evaluation {
    public var metrics: Pinecone.Evaluation.Path.Evaluation.Metrics { .init(contract: contract) }
}
