public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files.Delete {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Task.Files.Delete {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Task.Files.Delete.Item { .init(contract: contract, id: id, path: path) }
}

extension Pinecone.Nexus.Path.Task.Files.Delete.Item {
    public func delete() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedTaskFile { try await self.contract.tasks.files.delete.delete(id: self.id, path: self.path) }
}
