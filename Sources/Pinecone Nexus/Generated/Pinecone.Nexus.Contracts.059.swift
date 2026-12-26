public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Queries {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Queries {
    public func callAsFunction(_ id: String) -> Pinecone.Nexus.Path.Queries.Item { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Queries.Item {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Query { try await self.contract.queries.get(id: self.id) }

    public func cancel() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Query { try await self.contract.queries.cancel(id: self.id) }

    public func feedback(rating: String, comment: String? = nil) async throws(Pinecone.Nexus.Failure) {
        try await self.contract.queries.feedback(id: self.id, PineconeNexusContracts.API.Queries.Request.Feedback(rating: rating, comment: comment))
    }
}
