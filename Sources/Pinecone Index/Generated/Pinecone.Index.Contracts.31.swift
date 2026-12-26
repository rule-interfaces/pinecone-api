public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct Delete: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var delete: Pinecone.Index.Path.Vectors.Delete { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.Delete {
    public func create(ids: [String]? = nil, deleteAll: Bool? = nil, namespace: String? = nil, filter: JSON? = nil) async throws(Pinecone.Index.Failure) -> JSON {
        try await self.contract.vectors.delete.create(PineconeIndexContracts.API.Vectors.Delete.Request.Create(ids: ids, deleteAll: deleteAll, namespace: namespace, filter: filter))
    }
}
