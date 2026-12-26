public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Organization: Sendable {
        package let contract: PineconeContracts.API
        package let organizationId: String
    }
}

extension Pinecone.Path.Admin {
    public func organization(_ organizationId: String) -> Pinecone.Path.Admin.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Pinecone.Path.Admin.Organization {
    public func get() async throws(Pinecone.Failure) -> Pinecone.Organization { try await self.contract.admin.organizations.get(organizationId: self.organizationId) }

    public func update(name: String? = nil) async throws(Pinecone.Failure) -> Pinecone.Organization {
        try await self.contract.admin.organizations.update(organizationId: self.organizationId, PineconeContracts.API.Admin.Organizations.Request.Update(name: name))
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.organizations.delete(organizationId: self.organizationId) }
}
