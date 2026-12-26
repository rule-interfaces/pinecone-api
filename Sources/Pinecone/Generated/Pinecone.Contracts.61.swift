public import Pinecone_Types

extension Pinecone.Path.Prometheus {
    public struct Projects: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Prometheus {
    public var projects: Pinecone.Path.Prometheus.Projects { .init(contract: contract) }
}
