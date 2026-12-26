public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Manifest {
    public struct Templates: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path.Manifest {
    public var templates: Pinecone.Nexus.Path.Manifest.Templates { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Manifest.Templates {
    public func list() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ManifestTemplateCatalog { try await self.contract.manifest.templates.list() }
}
