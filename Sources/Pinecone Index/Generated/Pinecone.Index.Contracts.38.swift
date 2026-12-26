public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct NamespaceAliases: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var namespaceAliases: Pinecone.Index.Path.NamespaceAliases { .init(contract: contract) }
}

extension Pinecone.Index.Path.NamespaceAliases {
    public func list(
        limit: Int32? = nil,
        paginationToken: String? = nil,
        prefix: String? = nil,
        targetNamespace: String? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListNamespaceAliasesResult {
        try await self.contract.namespaceAliases.list(
            PineconeIndexContracts.API.NamespaceAliases.Request.ListQuery(limit: limit, paginationToken: paginationToken, prefix: prefix, targetNamespace: targetNamespace)
        )
    }

    public func create(name: String, targetNamespace: String) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription {
        try await self.contract.namespaceAliases.create(PineconeIndexContracts.API.NamespaceAliases.Request.Create(name: name, targetNamespace: targetNamespace))
    }
}
