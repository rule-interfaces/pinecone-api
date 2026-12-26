public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source.Delete {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Context.Source.Delete {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Context.Source.Delete.Item { .init(contract: contract, slug: slug, path: path) }
}

extension Pinecone.Nexus.Path.Context.Source.Delete.Item {
    public func delete() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedSourceFile { try await self.contract.contexts.source.delete.delete(slug: self.slug, path: self.path) }
}
