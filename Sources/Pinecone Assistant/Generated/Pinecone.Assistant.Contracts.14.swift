public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path.Chat.Item {
    public struct Chat: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Assistant.Path.Chat.Item {
    public var chat: Pinecone.Assistant.Path.Chat.Item.Chat { .init(contract: contract, assistantName: assistantName) }
}
