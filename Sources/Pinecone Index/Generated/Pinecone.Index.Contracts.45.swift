public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Namespace.Documents {
    public struct Search: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Namespace.Documents {
    public var search: Pinecone.Index.Path.Namespace.Documents.Search { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace.Documents.Search {
    public func create(
        scoreBy: [Pinecone.Index.DocumentScoringMethod],
        topK: Int32,
        fusion: Pinecone.Index.DocumentSearchFusion? = nil,
        includeFields: [String]? = nil,
        filter: JSON? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.SearchDocumentsResult {
        try await self.contract.namespaces.documents.search.create(
            namespace: self.namespace,
            PineconeIndexContracts.API.Namespaces.Documents.Search.Request.Create(scoreBy: scoreBy, topK: topK, fusion: fusion, includeFields: includeFields, filter: filter)
        )
    }
}
