public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Query: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var query: Pinecone.Index.Path.Query { .init(contract: contract) }
}

extension Pinecone.Index.Path.Query {
    public func create(
        topK: Int64,
        namespace: String? = nil,
        filter: JSON? = nil,
        includeValues: Bool? = nil,
        includeMetadata: Bool? = nil,
        vector: [Double]? = nil,
        sparseVector: Pinecone.Index.SparseValues? = nil,
        id: String? = nil,
        scanFactor: Double? = nil,
        maxCandidates: Int64? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.QueryResponse {
        try await self.contract.query.create(
            PineconeIndexContracts.API.Query.Request.Create(
                topK: topK,
                namespace: namespace,
                filter: filter,
                includeValues: includeValues,
                includeMetadata: includeMetadata,
                vector: vector,
                sparseVector: sparseVector,
                id: id,
                scanFactor: scanFactor,
                maxCandidates: maxCandidates
            )
        )
    }
}
