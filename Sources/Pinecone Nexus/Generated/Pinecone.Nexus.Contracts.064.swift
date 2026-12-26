public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Stats: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var stats: Pinecone.Nexus.Path.Stats { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Stats {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ProjectTaskStats { try await self.contract.stats.get() }
}
