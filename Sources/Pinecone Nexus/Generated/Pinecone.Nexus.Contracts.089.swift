public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct SourceMetadataFields: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var sourceMetadataFields: Pinecone.Nexus.Path.Context.SourceMetadataFields { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.SourceMetadataFields {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadataFields { try await self.contract.contexts.sourceMetadataFields.get(slug: self.slug) }
}
