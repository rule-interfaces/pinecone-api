public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connector {
    public struct Items: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path.Connector {
    public var items: Pinecone.Nexus.Path.Connector.Items { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Connector.Items {
    public func get(folder: String? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorItemList {
        try await self.contract.connectors.items.get(id: self.id, PineconeNexusContracts.API.Connectors.Items.Request.GetQuery(folder: folder))
    }
}
