public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct ServiceAccounts: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var serviceAccounts: Pinecone.Path.Admin.ServiceAccounts { .init(contract: contract) }
}

extension Pinecone.Path.Admin.ServiceAccounts {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.ServiceAccountList {
        try await self.contract.admin.serviceAccounts.list(PineconeContracts.API.Admin.ServiceAccounts.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(name: String, roleBindings: [Pinecone.RoleBindingInput]? = nil) async throws(Pinecone.Failure) -> Pinecone.ServiceAccountWithSecret {
        try await self.contract.admin.serviceAccounts.create(PineconeContracts.API.Admin.ServiceAccounts.Request.Create(name: name, roleBindings: roleBindings))
    }
}
