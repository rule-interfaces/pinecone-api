public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Auth {
    public struct Login: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path.Auth {
    public var login: Pinecone.Nexus.Path.Auth.Login { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Auth.Login {
    public func create(apiKey: String? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.LoginResult {
        try await self.contract.auth.login.create(PineconeNexusContracts.API.Auth.Login.Request.Create(apiKey: apiKey))
    }
}
