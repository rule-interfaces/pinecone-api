public import JSON
public import Pinecone_Types

extension Pinecone.Path {
    public struct Rerank: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var rerank: Pinecone.Path.Rerank { .init(contract: contract) }
}

extension Pinecone.Path.Rerank {
    public func create(
        model: String,
        query: String,
        documents: [JSON],
        topN: Int64? = nil,
        returnDocuments: Bool? = nil,
        rankFields: [String]? = nil,
        parameters: JSON? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.RerankResult {
        try await self.contract.rerank.create(
            PineconeContracts.API.Rerank.Request.Create(model: model, query: query, documents: documents, topN: topN, returnDocuments: returnDocuments, rankFields: rankFields, parameters: parameters)
        )
    }
}
