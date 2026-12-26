public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connectors {
    public struct Oauth: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path.Connectors {
    public var oauth: Pinecone.Nexus.Path.Connectors.Oauth { .init(contract: contract) }
}
