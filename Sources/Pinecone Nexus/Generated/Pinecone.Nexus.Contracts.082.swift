public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source {
    public struct Stats: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Source {
    public var stats: Pinecone.Nexus.Path.Context.Source.Stats { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Source.Stats {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceStats { try await self.contract.contexts.source.stats.get(slug: self.slug) }
}
