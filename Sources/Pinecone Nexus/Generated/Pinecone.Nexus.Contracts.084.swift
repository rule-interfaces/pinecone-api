public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Source {
    public struct Read: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Source {
    public var read: Pinecone.Nexus.Path.Context.Source.Read { .init(contract: contract, slug: slug) }
}
