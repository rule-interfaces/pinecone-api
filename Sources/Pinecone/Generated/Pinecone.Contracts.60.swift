public import Pinecone_Types

extension Pinecone.Path {
    public struct Prometheus: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var prometheus: Pinecone.Path.Prometheus { .init(contract: contract) }
}
