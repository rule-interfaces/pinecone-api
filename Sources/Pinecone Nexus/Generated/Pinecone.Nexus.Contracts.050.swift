public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Connectors: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var connectors: Pinecone.Nexus.Path.Connectors { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Connectors {
    public func list(kind: String? = nil) async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ConnectorView] {
        try await self.contract.connectors.list(PineconeNexusContracts.API.Connectors.Request.ListQuery(kind: kind))
    }
}
