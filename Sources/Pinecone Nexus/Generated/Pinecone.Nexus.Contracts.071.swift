public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Connectors: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var connectors: Pinecone.Nexus.Path.Context.Connectors { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Connectors {
    public func list() async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ContextConnectorView] { try await self.contract.contexts.connectors.list(slug: self.slug) }
}
