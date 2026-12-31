public import HTTP
public import HTTP_Router_Interface
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Queries.Item {
    public struct Events: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Queries.Item {
    public var events: Pinecone.Nexus.Path.Queries.Item.Events { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Queries.Item.Events {
    public func get(lastEventId: String? = nil) async throws(Pinecone.Nexus.Failure) -> HTTP.Stream<Pinecone.Nexus.QueryStream, Pinecone.Nexus.Failure> {
        try await self.contract.queries.events.get(id: self.id, PineconeNexusContracts.API.Queries.Events.Request.GetHeaders(lastEventId: lastEventId))
    }
}
