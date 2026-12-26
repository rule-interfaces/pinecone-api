public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Source: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var source: Pinecone.Nexus.Path.Context.Source { .init(contract: contract, slug: slug) }
}
