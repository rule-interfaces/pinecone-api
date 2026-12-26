public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Auth: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var auth: Pinecone.Nexus.Path.Auth { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Auth {
    public func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.IdentityResponse { try await self.contract.auth.get() }
}
