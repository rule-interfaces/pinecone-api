public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path {
    public struct Chat: Sendable {
        package let contract: PineconeAssistantContracts.API
    }
}

extension Pinecone.Assistant.Path {
    public var chat: Pinecone.Assistant.Path.Chat { .init(contract: contract) }
}
