public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Organizations: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var organizations: Pinecone.Path.Admin.Organizations { .init(contract: contract) }
}

extension Pinecone.Path.Admin.Organizations {
    public func list() async throws(Pinecone.Failure) -> Pinecone.OrganizationList { try await self.contract.admin.organizations.list() }
}
