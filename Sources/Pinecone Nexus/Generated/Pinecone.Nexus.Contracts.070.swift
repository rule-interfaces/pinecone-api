public import JSON
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Context: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path {
    public func context(_ slug: String) -> Pinecone.Nexus.Path.Context { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse { try await self.contract.contexts.get(slug: self.slug) }

    public func replace(
        slug: String? = nil,
        name: String? = nil,
        description: String? = nil,
        guide: String? = nil,
        manifest: Pinecone.Nexus.Manifest? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse {
        try await self.contract.contexts.replace(
            slug: self.slug,
            PineconeNexusContracts.API.Contexts.Request.Replace(slug: slug, name: name, description: description, guide: guide, manifest: manifest)
        )
    }

    public func delete() async throws(Pinecone.Nexus.Failure) { try await self.contract.contexts.delete(slug: self.slug) }

    public func optimize(
        evalPassRateThreshold: Double? = nil,
        retrievalP90LatencyMs: Int64? = nil,
        optimizeTimeoutSeconds: Int64? = nil,
        maxIterations: Int64? = nil,
        maxToolTurns: Int64? = nil,
        models: [String]? = nil,
        candidateQueries: [Pinecone.Nexus.CandidateQuery]? = nil,
        pineconeApiKey: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.optimize(
            slug: self.slug,
            PineconeNexusContracts.API.Contexts.Request.Optimize(
                evalPassRateThreshold: evalPassRateThreshold,
                retrievalP90LatencyMs: retrievalP90LatencyMs,
                optimizeTimeoutSeconds: optimizeTimeoutSeconds,
                maxIterations: maxIterations,
                maxToolTurns: maxToolTurns,
                models: models,
                candidateQueries: candidateQueries,
                pineconeApiKey: pineconeApiKey
            )
        )
    }

    public func explore(guide: String? = nil, pineconeApiKey: String? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.explore(slug: self.slug, PineconeNexusContracts.API.Contexts.Request.Explore(guide: guide, pineconeApiKey: pineconeApiKey))
    }

    public func profile(
        manifest: PineconeNexusContracts.API.Contexts.Request.Profile.Manifest? = nil,
        pineconeApiKey: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.profile(slug: self.slug, PineconeNexusContracts.API.Contexts.Request.Profile(manifest: manifest, pineconeApiKey: pineconeApiKey))
    }

    public func sourceMetadataSearch(
        filter: JSON? = nil,
        limit: Int64? = nil,
        paginationToken: String? = nil,
        includeMetadata: Bool? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadataSearchResult {
        try await self.contract.contexts.sourceMetadataSearch(
            slug: self.slug,
            PineconeNexusContracts.API.Contexts.Request.SourceMetadataSearch(filter: filter, limit: limit, paginationToken: paginationToken, includeMetadata: includeMetadata)
        )
    }
}
