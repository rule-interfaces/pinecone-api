public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct Projects: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var projects: Pinecone.Path.Admin.Projects { .init(contract: contract) }
}

extension Pinecone.Path.Admin.Projects {
    public func list() async throws(Pinecone.Failure) -> Pinecone.ProjectList { try await self.contract.admin.projects.list() }

    public func create(name: String, maxPods: Int64? = nil, forceEncryptionWithCmek: Bool? = nil) async throws(Pinecone.Failure) -> Pinecone.Project {
        try await self.contract.admin.projects.create(PineconeContracts.API.Admin.Projects.Request.Create(name: name, maxPods: maxPods, forceEncryptionWithCmek: forceEncryptionWithCmek))
    }
}
