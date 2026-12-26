public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Namespaces: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var namespaces: Pinecone.Index.Path.Namespaces { .init(contract: contract) }
}

extension Pinecone.Index.Path.Namespaces {
    public func list(limit: Int32? = nil, paginationToken: String? = nil, prefix: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListNamespacesResponse {
        try await self.contract.namespaces.list(PineconeIndexContracts.API.Namespaces.Request.ListQuery(limit: limit, paginationToken: paginationToken, prefix: prefix))
    }

    public func create(name: String, schema: Pinecone.Index.MetadataSchema? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceDescription {
        try await self.contract.namespaces.create(PineconeIndexContracts.API.Namespaces.Request.Create(name: name, schema: schema))
    }
}
