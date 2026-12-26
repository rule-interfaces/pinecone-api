public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct SourceMetadata: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var sourceMetadata: Pinecone.Nexus.Path.Context.SourceMetadata { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.SourceMetadata {
    public func replace(_ request: [String: JSON]) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.PutSourceMetadataResult {
        try await self.contract.contexts.sourceMetadata.replace(slug: self.slug, request).body
    }

    public func replaceReply(
        _ request: [String: JSON]
    ) async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders, Pinecone.Nexus.PutSourceMetadataResult> {
        try await self.contract.contexts.sourceMetadata.replace(slug: self.slug, request)
    }
}
