public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context.Import {
    public struct Upload: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context.Import {
    public var upload: Pinecone.Nexus.Path.Context.Import.Upload { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Import.Upload {
    public func create(
        _ query: PineconeNexusContracts.API.Contexts.Import.Upload.Request.CreateQuery,
        _ request: PineconeNexusContracts.API.Contexts.Import.Upload.Request.Create
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.`import`.upload.create(slug: self.slug, query, request)
    }
}
