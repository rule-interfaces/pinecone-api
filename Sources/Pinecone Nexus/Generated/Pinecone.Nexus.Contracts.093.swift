public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Knowledge {
    public struct Stats: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Knowledge {
    public var stats: Pinecone.Nexus.Path.Context.Knowledge.Stats { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Knowledge.Stats {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.FileStats { try await self.contract.contexts.knowledge.stats.get(slug: self.slug) }
}
