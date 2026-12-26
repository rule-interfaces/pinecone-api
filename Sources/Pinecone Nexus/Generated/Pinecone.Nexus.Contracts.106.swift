public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files.List {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Task.Files.List {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Task.Files.List.Item { .init(contract: contract, id: id, path: path) }
}

extension Pinecone.Nexus.Path.Task.Files.List.Item {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileListing {
        try await self.contract.tasks.files.list.list(id: self.id, path: self.path, PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdPathQuery(offset: offset, limit: limit))
    }
}
