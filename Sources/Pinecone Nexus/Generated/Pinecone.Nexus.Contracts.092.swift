public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Knowledge.List {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Context.Knowledge.List {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Context.Knowledge.List.Item { .init(contract: contract, slug: slug, path: path) }
}

extension Pinecone.Nexus.Path.Context.Knowledge.List.Item {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DirListing {
        try await self.contract.contexts.knowledge.list.list(
            slug: self.slug,
            path: self.path,
            PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugPathQuery(offset: offset, limit: limit)
        )
    }
}
