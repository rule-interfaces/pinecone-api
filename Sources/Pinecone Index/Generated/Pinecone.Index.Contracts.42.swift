public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct Namespace: Sendable {
        package let contract: PineconeIndexContracts.API
        package let namespace: String
    }
}

extension Pinecone.Index.Path {
    public func namespace(_ namespace: String) -> Pinecone.Index.Path.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Pinecone.Index.Path.Namespace {
    public func get() async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceDescription { try await self.contract.namespaces.get(namespace: self.namespace) }

    public func delete() async throws(Pinecone.Index.Failure) -> JSON { try await self.contract.namespaces.delete(namespace: self.namespace) }
}
