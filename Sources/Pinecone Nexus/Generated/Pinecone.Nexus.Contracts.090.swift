public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Knowledge: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var knowledge: Pinecone.Nexus.Path.Context.Knowledge { .init(contract: contract, slug: slug) }
}
