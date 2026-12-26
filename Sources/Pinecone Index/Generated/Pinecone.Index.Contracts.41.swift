public import Pinecone_Index_Types

extension Pinecone.Index.Path.Records {
    public struct Namespace: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path.Records {
    public func namespace(_ namespace: String) -> Pinecone.Index.Path.Records.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Records.Namespace {
    public func upsert(_ request: [Pinecone.Index.UpsertRecord]) async throws(Pinecone.Index.Failure) { try await self.contract.records.namespaces.upsert(namespace: self.namespace, request) }

    public func search(
        query: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Query,
        fields: [String]? = nil,
        rerank: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Rerank? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.SearchRecordsResponse {
        try await self.contract.records.namespaces.search(namespace: self.namespace, PineconeIndexContracts.API.Records.Namespaces.Request.Search(query: query, fields: fields, rerank: rerank))
    }
}
