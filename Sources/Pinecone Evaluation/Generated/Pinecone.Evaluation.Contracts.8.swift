public import Pinecone_Evaluation_Types

extension Pinecone.Evaluation.Path.Evaluation.Metrics {
    public struct Alignment: Sendable {
        package let contract: PineconeEvaluationContracts.API
    }
}

extension Pinecone.Evaluation.Path.Evaluation.Metrics {
    public var alignment: Pinecone.Evaluation.Path.Evaluation.Metrics.Alignment { .init(contract: contract) }
}

extension Pinecone.Evaluation.Path.Evaluation.Metrics.Alignment {
    public func create(question: String, answer: String, groundTruthAnswer: String) async throws(Pinecone.Evaluation.Failure) -> Pinecone.Evaluation.AlignmentResponse {
        try await self.contract.evaluation.metrics.alignment.create(
            PineconeEvaluationContracts.API.Evaluation.Metrics.Alignment.Request.Create(question: question, answer: answer, groundTruthAnswer: groundTruthAnswer)
        )
    }
}
