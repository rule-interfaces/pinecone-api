public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connectors {
    public struct Keys: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path.Connectors {
    public var keys: Pinecone.Nexus.Path.Connectors.Keys { .init(contract: contract) }
}
