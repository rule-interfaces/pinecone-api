public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Project: Sendable {
        package let contract: PineconeContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin {
    public func project(_ projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Pinecone.Path.Admin.Project { .init(contract: contract, projectId: projectId) }
}

extension Pinecone.Path.Admin.Project {
    public func get() async throws(Pinecone.Failure) -> Pinecone.Project { try await self.contract.admin.projects.get(projectId: self.projectId) }

    public func update(name: String? = nil, maxPods: Int64? = nil, forceEncryptionWithCmek: Bool? = nil) async throws(Pinecone.Failure) -> Pinecone.Project {
        try await self.contract.admin.projects.update(
            projectId: self.projectId,
            PineconeContracts.API.Admin.Projects.Request.Update(name: name, maxPods: maxPods, forceEncryptionWithCmek: forceEncryptionWithCmek)
        )
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.admin.projects.delete(projectId: self.projectId) }
}
