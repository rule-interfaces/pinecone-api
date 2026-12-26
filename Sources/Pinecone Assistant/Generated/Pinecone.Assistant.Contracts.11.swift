public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path.Operations {
    public struct Item: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Assistant.Path.Operations {
    public func callAsFunction(_ assistantName: String) -> Pinecone.Assistant.Path.Operations.Item { .init(contract: contract, assistantName: assistantName) }
}

extension Pinecone.Assistant.Path.Operations.Item {
    public func list(
        operationType: String? = nil,
        status: String? = nil,
        limit: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationList {
        try await self.contract.operations.list(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Operations.Request.ListQuery(operationType: operationType, status: status, limit: limit, paginationToken: paginationToken)
        )
    }
}
