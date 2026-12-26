public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Curate: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var curate: Pinecone.Nexus.Path.Context.Curate { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Curate {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.CurationState { try await self.contract.contexts.curate.get(slug: self.slug) }

    public func create(
        force: Bool? = nil,
        batchSize: Int64? = nil,
        scope: String? = nil,
        trigger: String? = nil,
        model: String? = nil,
        pineconeApiKey: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.curate.create(
            slug: self.slug,
            PineconeNexusContracts.API.Contexts.Curate.Request.Create(force: force, batchSize: batchSize, scope: scope, trigger: trigger, model: model, pineconeApiKey: pineconeApiKey)
        )
    }
}
