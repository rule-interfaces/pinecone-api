public import Coder
public import IETF_RFC_9562
public import Pinecone_Types

extension Pinecone.Path.Admin.Project {
    public struct ApiKeys: Sendable {
        package let contract: PineconeContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Pinecone.Path.Admin.Project {
    public var apiKeys: Pinecone.Path.Admin.Project.ApiKeys { .init(contract: contract, projectId: projectId) }
}

extension Pinecone.Path.Admin.Project.ApiKeys {
    public func list() async throws(Pinecone.Failure) -> Pinecone.ListApiKeysResponse { try await self.contract.admin.projects.apiKeys.list(projectId: self.projectId) }

    public func create(name: String, roles: [String]? = nil) async throws(Pinecone.Failure) -> Pinecone.APIKeyWithSecret {
        try await self.contract.admin.projects.apiKeys.create(projectId: self.projectId, PineconeContracts.API.Admin.Projects.ApiKeys.Request.Create(name: name, roles: roles))
    }
}
