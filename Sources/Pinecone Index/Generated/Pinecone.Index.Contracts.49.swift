public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct List: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var list: Pinecone.Index.Path.Namespace.Documents.List { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.List {
    public func create(prefix: String? = nil, limit: Int32? = nil, paginationToken: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListDocumentsResult {
        try await self.contract.namespaces.documents.list.create(
            namespace: self.namespace,
            PineconeIndexContracts.API.Namespaces.Documents.List.Request.Create(prefix: prefix, limit: limit, paginationToken: paginationToken)
        )
    }
}
