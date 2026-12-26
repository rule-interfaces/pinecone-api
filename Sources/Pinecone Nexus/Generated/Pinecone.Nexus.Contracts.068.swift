public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Connector: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path {
    public func connector(_ id: String) -> Pinecone.Nexus.Path.Connector { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Connector {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorView { try await self.contract.connectors.get(id: self.id) }

    public func delete() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedConnector { try await self.contract.connectors.delete(id: self.id) }
}
