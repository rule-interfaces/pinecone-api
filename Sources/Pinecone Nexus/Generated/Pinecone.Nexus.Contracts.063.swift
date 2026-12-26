public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Sessions: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var sessions: Pinecone.Nexus.Path.Sessions { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Sessions {
    public func list(limit: Int64? = nil, queriesActive: Bool? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SessionList {
        try await self.contract.sessions.list(PineconeNexusContracts.API.Sessions.Request.ListQuery(limit: limit, queriesActive: queriesActive))
    }
}
