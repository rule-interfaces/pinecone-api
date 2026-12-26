public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Contexts: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var contexts: Pinecone.Nexus.Path.Contexts { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Contexts {
    public func list() async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ContextResponse] { try await self.contract.contexts.list() }

    public func create(
        slug: String,
        name: String,
        description: String? = nil,
        guide: String? = nil,
        manifest: PineconeNexusContracts.API.Contexts.Request.Create.Manifest? = nil,
        kind: String? = nil,
        pineconeApiKey: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse {
        try await self.contract.contexts.create(
            PineconeNexusContracts.API.Contexts.Request.Create(slug: slug, name: name, description: description, guide: guide, manifest: manifest, kind: kind, pineconeApiKey: pineconeApiKey)
        )
    }
}
