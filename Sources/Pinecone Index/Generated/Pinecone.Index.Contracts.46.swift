public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct Fetch: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var fetch: Pinecone.Index.Path.Namespace.Documents.Fetch { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.Fetch {
    public func create(
        ids: [String]? = nil,
        filter: JSON? = nil,
        includeFields: [String]? = nil,
        paginationToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchDocumentsResult {
        try await self.contract.namespaces.documents.fetch.create(
            namespace: self.namespace,
            PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request.Create(ids: ids, filter: filter, includeFields: includeFields, paginationToken: paginationToken, limit: limit)
        )
    }
}
