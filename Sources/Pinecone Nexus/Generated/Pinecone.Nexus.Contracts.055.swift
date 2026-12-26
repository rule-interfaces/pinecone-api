public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connectors.Keys {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let provider: String
    }
}

extension Pinecone.Nexus.Path.Connectors.Keys {
    public func callAsFunction(_ provider: String) -> Pinecone.Nexus.Path.Connectors.Keys.Item { .init(contract: contract, provider: provider) }
}

extension Pinecone.Nexus.Path.Connectors.Keys.Item {
    public func create(apiKey: String, accountLabel: String? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorView {
        try await self.contract.connectors.keys.create(provider: self.provider, PineconeNexusContracts.API.Connectors.Keys.Request.Create(apiKey: apiKey, accountLabel: accountLabel))
    }
}
