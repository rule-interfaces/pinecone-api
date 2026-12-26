public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source {
    public struct Delete: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Source {
    public var delete: Pinecone.Nexus.Path.Context.Source.Delete { .init(contract: contract, slug: slug) }
}
