public import Pinecone_Types

extension Pinecone.Path {
    public struct Oauth: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var oauth: Pinecone.Path.Oauth { .init(contract: contract) }
}
