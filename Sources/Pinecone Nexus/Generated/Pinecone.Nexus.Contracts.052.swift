public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Connectors.Oauth {
    public struct Item: Sendable {
        package let contract: PineconeNexusContracts.API
        package let provider: String
    }
}

extension Pinecone.Nexus.Path.Connectors.Oauth {
    public func callAsFunction(_ provider: String) -> Pinecone.Nexus.Path.Connectors.Oauth.Item { .init(contract: contract, provider: provider) }
}
