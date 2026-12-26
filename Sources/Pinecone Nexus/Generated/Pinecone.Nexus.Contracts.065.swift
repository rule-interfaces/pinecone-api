public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Manifest: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var manifest: Pinecone.Nexus.Path.Manifest { .init(contract: contract) }
}
