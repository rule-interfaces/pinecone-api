public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Alias: Sendable {
        package let contract: PineconeIndexContracts.API
        package let aliasName: String
    }
}

extension Pinecone.Index.Path {
    public func alias(_ aliasName: String) -> Pinecone.Index.Path.Alias { .init(contract: contract, aliasName: aliasName) }
}

extension Pinecone.Index.Path.Alias {
    public func get() async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription { try await self.contract.namespaceAliases.get(aliasName: self.aliasName) }

    public func update(targetNamespace: String) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription {
        try await self.contract.namespaceAliases.update(aliasName: self.aliasName, PineconeIndexContracts.API.NamespaceAliases.Request.Update(targetNamespace: targetNamespace))
    }

    public func delete() async throws(Pinecone.Index.Failure) -> JSON { try await self.contract.namespaceAliases.delete(aliasName: self.aliasName) }
}
