public import HTTP
public import HTTP_Router_Interface
public import JSON
public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path.Chat.Item.Chat {
    public struct Completions: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Assistant.Path.Chat.Item.Chat {
    public var completions: Pinecone.Assistant.Path.Chat.Item.Chat.Completions { .init(contract: contract, assistantName: assistantName) }
}

extension Pinecone.Assistant.Path.Chat.Item.Chat.Completions {
    public func create(
        messages: [Pinecone.Assistant.MessageModel],
        model: String? = nil,
        temperature: Double? = nil,
        filter: JSON? = nil
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ChatCompletionModel {
        try await self.contract.chat.chat.completions.create(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create(messages: messages, model: model, temperature: temperature, filter: filter)
        )
    }

    public func createStream(
        messages: [Pinecone.Assistant.MessageModel],
        model: String? = nil,
        temperature: Double? = nil,
        filter: JSON? = nil
    ) async throws(Pinecone.Assistant.Failure) -> HTTP.Stream<Pinecone.Assistant.StreamChatCompletionChunkModel, Pinecone.Assistant.Failure> {
        try await self.contract.chat.chat.completions.createStream(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create(messages: messages, model: model, temperature: temperature, filter: filter)
        )
    }
}
