public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source {
    public struct Manifest: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Source {
    public var manifest: Pinecone.Nexus.Path.Context.Source.Manifest { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Source.Manifest {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceFileManifest { try await self.contract.contexts.source.manifest.get(slug: self.slug) }
}
