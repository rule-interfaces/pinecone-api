public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Queries: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var queries: Pinecone.Nexus.Path.Queries { .init(contract: contract) }
}
