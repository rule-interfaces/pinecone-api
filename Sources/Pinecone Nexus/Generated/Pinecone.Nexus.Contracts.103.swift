public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files {
    public struct Metadata: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Task.Files {
    public var metadata: Pinecone.Nexus.Path.Task.Files.Metadata { .init(contract: contract, id: id) }
}
