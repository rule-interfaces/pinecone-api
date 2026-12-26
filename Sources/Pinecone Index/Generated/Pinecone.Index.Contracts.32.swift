public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct Fetch: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var fetch: Pinecone.Index.Path.Vectors.Fetch { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.Fetch {
    public func get(ids: [String], namespace: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchResponse {
        try await self.contract.vectors.fetch.get(PineconeIndexContracts.API.Vectors.Fetch.Request.GetQuery(ids: ids, namespace: namespace))
    }
}
