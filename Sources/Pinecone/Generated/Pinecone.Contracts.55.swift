public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Invite: Sendable {
        package let contract: PineconeContracts.API
        package let inviteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func invite(_ inviteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.Invite { .init(contract: contract, inviteId: inviteId) }
}

extension Pinecone.Path.Admin.Invite {
    public func get() async throws(Pinecone.Failure) -> Pinecone.Invite { try await self.contract.admin.invites.get(inviteId: self.inviteId) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.invites.delete(inviteId: self.inviteId) }

    public func resend() async throws(Pinecone.Failure) -> Pinecone.Invite { try await self.contract.admin.invites.resend(inviteId: self.inviteId) }
}
