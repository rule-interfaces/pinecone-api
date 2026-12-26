public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Models: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var models: Pinecone.Nexus.Path.Models { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Models {
    public func list() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ModelCatalog { try await self.contract.models.list() }
}
