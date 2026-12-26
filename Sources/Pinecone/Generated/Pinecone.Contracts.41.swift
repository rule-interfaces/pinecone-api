public import Pinecone_Types

extension Pinecone.Path {
    public struct Admin: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var admin: Pinecone.Path.Admin { .init(contract: contract) }
}
