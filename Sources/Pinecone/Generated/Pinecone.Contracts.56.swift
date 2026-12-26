public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct ServiceAccount: Sendable {
        package let contract: PineconeContracts.API
        package let serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func serviceAccount(_ serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.ServiceAccount { .init(contract: contract, serviceAccountId: serviceAccountId) }
}

extension Pinecone.Path.Admin.ServiceAccount {
    public func get() async throws(Pinecone.Failure) -> Pinecone.ServiceAccount { try await self.contract.admin.serviceAccounts.get(serviceAccountId: self.serviceAccountId) }

    public func update(name: String? = nil) async throws(Pinecone.Failure) -> Pinecone.ServiceAccount {
        try await self.contract.admin.serviceAccounts.update(serviceAccountId: self.serviceAccountId, PineconeContracts.API.Admin.ServiceAccounts.Request.Update(name: name))
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.serviceAccounts.delete(serviceAccountId: self.serviceAccountId) }

    public func rotateSecret() async throws(Pinecone.Failure) -> Pinecone.ServiceAccountWithSecret {
        try await self.contract.admin.serviceAccounts.rotateSecret(serviceAccountId: self.serviceAccountId)
    }
}
