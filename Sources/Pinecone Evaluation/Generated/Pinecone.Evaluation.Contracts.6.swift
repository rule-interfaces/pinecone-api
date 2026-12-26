public import Pinecone_Evaluation_Types

extension Pinecone.Evaluation.Path {
    public struct Evaluation: Sendable {
        package let contract: PineconeEvaluationContracts.API
    }
}

extension Pinecone.Evaluation.Path {
    public var evaluation: Pinecone.Evaluation.Path.Evaluation { .init(contract: contract) }
}
