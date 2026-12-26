public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files {
    public struct List: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Task.Files {
    public var list: Pinecone.Nexus.Path.Task.Files.List { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Task.Files.List {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileListing {
        try await self.contract.tasks.files.list.list(id: self.id, PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdQuery(offset: offset, limit: limit))
    }
}
