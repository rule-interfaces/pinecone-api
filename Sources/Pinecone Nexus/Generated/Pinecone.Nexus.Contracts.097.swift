public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct SourceMetadataStep: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public func sourceMetadata(_ path: String) -> Pinecone.Nexus.Path.Context.SourceMetadataStep { .init(contract: contract, slug: slug, path: path) }
}

extension Pinecone.Nexus.Path.Context.SourceMetadataStep {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadata { try await self.contract.contexts.sourceMetadata.get(slug: self.slug, path: self.path) }
}
