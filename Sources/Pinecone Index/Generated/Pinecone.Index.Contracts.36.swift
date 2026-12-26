public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct Upsert: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var upsert: Pinecone.Index.Path.Vectors.Upsert { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.Upsert {
    public func create(vectors: [Pinecone.Index.Vector], namespace: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpsertResponse {
        try await self.contract.vectors.upsert.create(PineconeIndexContracts.API.Vectors.Upsert.Request.Create(vectors: vectors, namespace: namespace))
    }
}
