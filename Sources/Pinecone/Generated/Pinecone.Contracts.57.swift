public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct RoleBinding: Sendable {
        package let contract: PineconeContracts.API
        package let roleBindingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func roleBinding(_ roleBindingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.RoleBinding { .init(contract: contract, roleBindingId: roleBindingId) }
}

extension Pinecone.Path.Admin.RoleBinding {
    public func get() async throws(Pinecone.Failure) -> Pinecone.RoleBinding { try await self.contract.admin.roleBindings.get(roleBindingId: self.roleBindingId) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.roleBindings.delete(roleBindingId: self.roleBindingId) }
}
