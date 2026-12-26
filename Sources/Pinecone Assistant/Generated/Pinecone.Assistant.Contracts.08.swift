public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path {
    public struct Files: Sendable {
        package let contract: PineconeAssistantContracts.API
    }
}

extension Pinecone.Assistant.Path {
    public var files: Pinecone.Assistant.Path.Files { .init(contract: contract) }
}
