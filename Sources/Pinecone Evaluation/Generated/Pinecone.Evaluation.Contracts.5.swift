public import Pinecone_Evaluation_Types

extension Pinecone.Evaluation {
    public struct Path: Sendable {
        package let contract: PineconeEvaluationContracts.API

        public init(_ api: PineconeEvaluationContracts.API) { contract = api }
    }
}
