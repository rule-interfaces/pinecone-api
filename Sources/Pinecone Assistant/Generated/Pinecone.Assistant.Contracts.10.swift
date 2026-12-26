public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path {
    public struct Operations: Sendable {
        package let contract: PineconeAssistantContracts.API
    }
}

extension Pinecone.Assistant.Path {
    public var operations: Pinecone.Assistant.Path.Operations { .init(contract: contract) }
}
