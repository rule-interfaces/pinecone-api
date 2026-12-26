public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct User: Sendable {
        package let contract: PineconeContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.User { .init(contract: contract, userId: userId) }
}

extension Pinecone.Path.Admin.User {
    public func get() async throws(Pinecone.Failure) -> Pinecone.User { try await self.contract.admin.users.get(userId: self.userId) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.users.delete(userId: self.userId) }
}
