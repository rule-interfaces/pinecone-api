public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Knowledge {
    public struct Read: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Knowledge {
    public var read: Pinecone.Nexus.Path.Context.Knowledge.Read { .init(contract: contract, slug: slug) }
}
