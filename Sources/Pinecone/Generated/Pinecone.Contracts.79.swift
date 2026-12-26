public import Pinecone_Types

extension Pinecone.Path {
    public struct Collection: Sendable {
        package let contract: PineconeContracts.API
        package let collectionName: String
    }
}

extension Pinecone.Path {
    public func collection(_ collectionName: String) -> Pinecone.Path.Collection { .init(contract: contract, collectionName: collectionName) }
}

extension Pinecone.Path.Collection {
    public func get() async throws(Pinecone.Failure) -> Pinecone.CollectionModel { try await self.contract.collections.get(collectionName: self.collectionName) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.collections.delete(collectionName: self.collectionName) }
}
