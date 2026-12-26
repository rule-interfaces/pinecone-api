public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct List: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var list: Pinecone.Index.Path.Vectors.List { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.List {
    public func get(prefix: String? = nil, limit: Int64? = nil, paginationToken: String? = nil, namespace: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListResponse {
        try await self.contract.vectors.list.get(PineconeIndexContracts.API.Vectors.List.Request.GetQuery(prefix: prefix, limit: limit, paginationToken: paginationToken, namespace: namespace))
    }
}
