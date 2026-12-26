public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Curate {
    public struct DeleteSources: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Curate {
    public var deleteSources: Pinecone.Nexus.Path.Context.Curate.DeleteSources { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Curate.DeleteSources {
    public func create(sources: [String]) async throws(Pinecone.Nexus.Failure) {
        try await self.contract.contexts.curate.deleteSources.create(slug: self.slug, PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request.Create(sources: sources))
    }
}
