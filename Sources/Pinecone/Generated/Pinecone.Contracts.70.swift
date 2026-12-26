public import Pinecone_Types

extension Pinecone.Path.Oauth {
    public struct Token: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Oauth {
    public var token: Pinecone.Path.Oauth.Token { .init(contract: contract) }
}

extension Pinecone.Path.Oauth.Token {
    public func create(clientId: String, clientSecret: String, grantType: String, audience: String) async throws(Pinecone.Failure) -> Pinecone.TokenResponse {
        try await self.contract.oauth.token.create(PineconeContracts.API.Oauth.Token.Request.Create(clientId: clientId, clientSecret: clientSecret, grantType: grantType, audience: audience))
    }
}
