public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct Upsert: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var upsert: Pinecone.Index.Path.Namespace.Documents.Upsert { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.Upsert {
    public func create(documents: [Pinecone.Index.DocumentRecord]) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpsertDocumentsResult {
        try await self.contract.namespaces.documents.upsert.create(namespace: self.namespace, PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request.Create(documents: documents))
    }
}
