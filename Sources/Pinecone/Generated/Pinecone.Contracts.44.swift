public import Pinecone_Types

extension Pinecone.Path.Admin {
    public struct ApiKeys: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Admin {
    public var apiKeys: Pinecone.Path.Admin.ApiKeys { .init(contract: contract) }
}
