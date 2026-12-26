public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task {
    public struct Files: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Task {
    public var files: Pinecone.Nexus.Path.Task.Files { .init(contract: contract, id: id) }
}
