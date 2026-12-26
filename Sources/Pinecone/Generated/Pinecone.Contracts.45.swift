public import Coder
public import Email
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Users: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var users: Pinecone.Path.Admin.Users { .init(contract: contract) }
}

extension Pinecone.Path.Admin.Users {
    public func list(email: Coder::Coder.Text<Email::Email.Address>? = nil, limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.UserList {
        try await self.contract.admin.users.list(PineconeContracts.API.Admin.Users.Request.ListQuery(email: email, limit: limit, paginationToken: paginationToken))
    }
}
