public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files.Metadata {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Task.Files.Metadata {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Task.Files.Metadata.Item { .init(contract: contract, id: id, path: path) }
}

extension Pinecone.Nexus.Path.Task.Files.Metadata.Item {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileMetadata { try await self.contract.tasks.files.metadata.get(id: self.id, path: self.path) }
}
