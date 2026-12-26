public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Tasks {
    public struct Stats: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Tasks {
    public var stats: Pinecone.Nexus.Path.Context.Tasks.Stats { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Tasks.Stats {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextStats { try await self.contract.contexts.tasks.stats.get(slug: self.slug) }
}
