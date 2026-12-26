public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Queries.Item {
    public struct Trace: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Queries.Item {
    public var trace: Pinecone.Nexus.Path.Queries.Item.Trace { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Queries.Item.Trace {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Trace { try await self.contract.queries.trace.get(id: self.id) }
}
