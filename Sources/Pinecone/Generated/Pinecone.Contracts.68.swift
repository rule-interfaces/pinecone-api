public import Pinecone_Types

extension Pinecone.Path {
    public struct Workspaces: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var workspaces: Pinecone.Path.Workspaces { .init(contract: contract) }
}

extension Pinecone.Path.Workspaces {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.WorkspaceList {
        try await self.contract.workspaces.list(PineconeContracts.API.Workspaces.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(name: String, spec: Pinecone.WorkspaceSpec) async throws(Pinecone.Failure) -> Pinecone.WorkspaceModel {
        try await self.contract.workspaces.create(PineconeContracts.API.Workspaces.Request.Create(name: name, spec: spec))
    }
}
