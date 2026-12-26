public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct ApiKey: Sendable {
        package let contract: PineconeContracts.API
        package let apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func apiKey(_ apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Pinecone.Path.Admin.ApiKey {
    public func get() async throws(Pinecone.Failure) -> Pinecone.APIKey { try await self.contract.admin.apiKeys.get(apiKeyId: self.apiKeyId) }

    public func update(name: String? = nil, roles: [String]? = nil) async throws(Pinecone.Failure) -> Pinecone.APIKey {
        try await self.contract.admin.apiKeys.update(apiKeyId: self.apiKeyId, PineconeContracts.API.Admin.ApiKeys.Request.Update(name: name, roles: roles))
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.apiKeys.delete(apiKeyId: self.apiKeyId) }
}
