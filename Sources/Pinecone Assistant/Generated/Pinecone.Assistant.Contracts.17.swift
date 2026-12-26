public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path {
    public struct Operation: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
        package let operationId: String
    }
}

extension Pinecone.Assistant.Path {
    public func operation(_ assistantName: String, _ operationId: String) -> Pinecone.Assistant.Path.Operation { .init(contract: contract, assistantName: assistantName, operationId: operationId) }
}

extension Pinecone.Assistant.Path.Operation {
    public func get() async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel {
        try await self.contract.operations.get(assistantName: self.assistantName, operationId: self.operationId)
    }
}
