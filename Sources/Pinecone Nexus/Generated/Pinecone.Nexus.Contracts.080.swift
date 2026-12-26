public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source {
    public struct List: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Source {
    public var list: Pinecone.Nexus.Path.Context.Source.List { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Source.List {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DirListing {
        try await self.contract.contexts.source.list.list(slug: self.slug, PineconeNexusContracts.API.Contexts.Source.List.Request.ListSlugQuery(offset: offset, limit: limit))
    }
}
