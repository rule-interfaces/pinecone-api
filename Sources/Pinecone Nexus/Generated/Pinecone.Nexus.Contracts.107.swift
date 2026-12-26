public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files {
    public struct Delete: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Task.Files {
    public var delete: Pinecone.Nexus.Path.Task.Files.Delete { .init(contract: contract, id: id) }
}
