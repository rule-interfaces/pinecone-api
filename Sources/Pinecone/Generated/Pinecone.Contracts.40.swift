public import Pinecone_Types

extension Pinecone.Path {
    public struct Collections: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var collections: Pinecone.Path.Collections { .init(contract: contract) }
}

extension Pinecone.Path.Collections {
    public func list() async throws(Pinecone.Failure) -> Pinecone.CollectionList { try await self.contract.collections.list() }

    public func create(name: String, source: String) async throws(Pinecone.Failure) -> Pinecone.CollectionModel {
        try await self.contract.collections.create(PineconeContracts.API.Collections.Request.Create(name: name, source: source))
    }
}
