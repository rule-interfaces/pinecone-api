public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct Delete: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var delete: Pinecone.Index.Path.Namespace.Documents.Delete { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.Delete {
    public func create(ids: [String]? = nil, filter: JSON? = nil, deleteAll: Bool? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.DeleteDocumentsResult {
        try await self.contract.namespaces.documents.delete.create(
            namespace: self.namespace,
            PineconeIndexContracts.API.Namespaces.Documents.Delete.Request.Create(ids: ids, filter: filter, deleteAll: deleteAll)
        )
    }
}
