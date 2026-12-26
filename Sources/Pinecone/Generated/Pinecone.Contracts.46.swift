public import Coder
public import Email
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Invites: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var invites: Pinecone.Path.Admin.Invites { .init(contract: contract) }
}

extension Pinecone.Path.Admin.Invites {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.InviteList {
        try await self.contract.admin.invites.list(PineconeContracts.API.Admin.Invites.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(email: Coder::Coder.Text<Email::Email.Address>, roleBindings: [Pinecone.RoleBindingInput]) async throws(Pinecone.Failure) -> Pinecone.Invite {
        try await self.contract.admin.invites.create(PineconeContracts.API.Admin.Invites.Request.Create(email: email, roleBindings: roleBindings))
    }
}
