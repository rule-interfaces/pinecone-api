public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct Update: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var update: Pinecone.Index.Path.Namespace.Documents.Update { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.Update {
    public func create(
        documents: [Pinecone.Index.UpdateDocumentRecord]? = nil,
        filter: JSON? = nil,
        setFields: [String: JSON]? = nil,
        removeFields: [String]? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpdateDocumentsResult {
        try await self.contract.namespaces.documents.update.create(
            namespace: self.namespace,
            PineconeIndexContracts.API.Namespaces.Documents.Update.Request.Create(documents: documents, filter: filter, setFields: setFields, removeFields: removeFields)
        )
    }
}
