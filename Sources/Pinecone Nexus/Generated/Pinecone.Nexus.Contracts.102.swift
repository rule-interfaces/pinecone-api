public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Task.Files.Read {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
        package let path: String
    }
}

extension Pinecone.Nexus.Path.Task.Files.Read {
    public func callAsFunction(_ path: String) -> Pinecone.Nexus.Path.Task.Files.Read.Item { .init(contract: contract, id: id, path: path) }
}

extension Pinecone.Nexus.Path.Task.Files.Read.Item {
    public func get() async throws(Pinecone.Nexus.Failure) -> [Byte] { try await self.contract.tasks.files.read.get(id: self.id, path: self.path).body }

    public func getReply() async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders, [Byte]> {
        try await self.contract.tasks.files.read.get(id: self.id, path: self.path)
    }
}
