public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct RoleBindings: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var roleBindings: Pinecone.Path.Admin.RoleBindings { .init(contract: contract) }
}

extension Pinecone.Path.Admin.RoleBindings {
    public func list(
        principalType: String? = nil,
        principalId: String? = nil,
        resourceType: String? = nil,
        resourceId: String? = nil,
        role: String? = nil,
        limit: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.RoleBindingList {
        try await self.contract.admin.roleBindings.list(
            PineconeContracts.API.Admin.RoleBindings.Request.ListQuery(
                principalType: principalType,
                principalId: principalId,
                resourceType: resourceType,
                resourceId: resourceId,
                role: role,
                limit: limit,
                paginationToken: paginationToken
            )
        )
    }

    public func create(principalType: String, principalId: String, resourceType: String, role: String, resourceId: String? = nil) async throws(Pinecone.Failure) -> Pinecone.RoleBinding {
        try await self.contract.admin.roleBindings.create(
            PineconeContracts.API.Admin.RoleBindings.Request.Create(principalType: principalType, principalId: principalId, resourceType: resourceType, role: role, resourceId: resourceId)
        )
    }
}
