public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct FetchByMetadata: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var fetchByMetadata: Pinecone.Index.Path.Vectors.FetchByMetadata { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.FetchByMetadata {
    public func create(filter: JSON, namespace: String? = nil, limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchByMetadataResponse {
        try await self.contract.vectors.fetchByMetadata.create(
            PineconeIndexContracts.API.Vectors.FetchByMetadata.Request.Create(filter: filter, namespace: namespace, limit: limit, paginationToken: paginationToken)
        )
    }
}
