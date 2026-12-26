public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Project: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var project: Pinecone.Nexus.Path.Project { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Project {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ProjectWithWorkspaces { try await self.contract.project.get() }
}
