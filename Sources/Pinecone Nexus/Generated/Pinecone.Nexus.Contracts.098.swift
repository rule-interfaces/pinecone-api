public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Session: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path {
    public func session(_ id: String) -> Pinecone.Nexus.Path.Session { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Session {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SessionWithQueries { try await self.contract.sessions.get(id: self.id) }

    public func delete() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedSession { try await self.contract.sessions.delete(id: self.id) }
}
