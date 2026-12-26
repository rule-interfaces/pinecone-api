public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Connector: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
        package let connectorId: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public func connector(_ connectorId: String) -> Pinecone.Nexus.Path.Context.Connector { .init(contract: contract, slug: slug, connectorId: connectorId) }
}

extension Pinecone.Nexus.Path.Context.Connector {
    public func replace(enabled: Bool) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextConnectorView {
        try await self.contract.contexts.connectors.replace(slug: self.slug, connectorId: self.connectorId, PineconeNexusContracts.API.Contexts.Connectors.Request.Replace(enabled: enabled))
    }
}
