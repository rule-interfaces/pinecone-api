public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files {
    public struct Read: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Task.Files {
    public var read: Pinecone.Nexus.Path.Task.Files.Read { .init(contract: contract, id: id) }
}
