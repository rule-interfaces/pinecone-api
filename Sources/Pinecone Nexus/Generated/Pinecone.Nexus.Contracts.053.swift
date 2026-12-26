public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connectors.Oauth.Item {
    public struct Start: Sendable {
        package let contract: PineconeNexusContracts.API
        package let provider: String
    }
}

extension Pinecone.Nexus.Path.Connectors.Oauth.Item {
    public var start: Pinecone.Nexus.Path.Connectors.Oauth.Item.Start { .init(contract: contract, provider: provider) }
}

extension Pinecone.Nexus.Path.Connectors.Oauth.Item.Start {
    public func get(returnTo: String? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorOauthStart {
        try await self.contract.connectors.oauth.start.get(provider: self.provider, PineconeNexusContracts.API.Connectors.Oauth.Start.Request.GetQuery(returnTo: returnTo))
    }
}
