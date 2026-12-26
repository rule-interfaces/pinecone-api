public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Manifest: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var manifest: Pinecone.Nexus.Path.Context.Manifest { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Manifest {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.NullableManifest? { try await self.contract.contexts.manifest.get(slug: self.slug) }
}
