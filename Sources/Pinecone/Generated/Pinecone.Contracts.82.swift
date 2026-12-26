public import Pinecone_Types

extension Pinecone.Path {
    public struct Workspace: Sendable {
        package let contract: PineconeContracts.API
        package let workspaceName: String
    }
}

extension Pinecone.Path {
    public func workspace(_ workspaceName: String) -> Pinecone.Path.Workspace { .init(contract: contract, workspaceName: workspaceName) }
}

extension Pinecone.Path.Workspace {
    public func get() async throws(Pinecone.Failure) -> Pinecone.WorkspaceModel { try await self.contract.workspaces.get(workspaceName: self.workspaceName) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.workspaces.delete(workspaceName: self.workspaceName) }
}
