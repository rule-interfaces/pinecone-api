public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Tasks: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var tasks: Pinecone.Nexus.Path.Context.Tasks { .init(contract: contract, slug: slug) }
}
