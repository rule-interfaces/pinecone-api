public import HTTP
public import HTTP_Router_Interface
public import JSON
public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path.Chat {
    public struct Item: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Assistant.Path.Chat {
    public func callAsFunction(_ assistantName: String) -> Pinecone.Assistant.Path.Chat.Item { .init(contract: contract, assistantName: assistantName) }
}

extension Pinecone.Assistant.Path.Chat.Item {
    public func create(
        messages: [Pinecone.Assistant.MessageModel],
        model: String? = nil,
        temperature: Double? = nil,
        filter: JSON? = nil,
        jsonResponse: Bool? = nil,
        includeHighlights: Bool? = nil,
        contextOptions: Pinecone.Assistant.ContextOptionsModel? = nil
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ChatModel {
        try await self.contract.chat.create(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Chat.Request.Create(
                messages: messages,
                model: model,
                temperature: temperature,
                filter: filter,
                jsonResponse: jsonResponse,
                includeHighlights: includeHighlights,
                contextOptions: contextOptions
            )
        )
    }

    public func createStream(
        messages: [Pinecone.Assistant.MessageModel],
        model: String? = nil,
        temperature: Double? = nil,
        filter: JSON? = nil,
        jsonResponse: Bool? = nil,
        includeHighlights: Bool? = nil,
        contextOptions: Pinecone.Assistant.ContextOptionsModel? = nil
    ) async throws(Pinecone.Assistant.Failure) -> HTTP.Stream<Pinecone.Assistant.StreamChatChunkModel, Pinecone.Assistant.Failure> {
        try await self.contract.chat.createStream(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Chat.Request.Create(
                messages: messages,
                model: model,
                temperature: temperature,
                filter: filter,
                jsonResponse: jsonResponse,
                includeHighlights: includeHighlights,
                contextOptions: contextOptions
            )
        )
    }

    public func context(
        query: String? = nil,
        filter: JSON? = nil,
        messages: [Pinecone.Assistant.MessageModel]? = nil,
        topK: Int64? = nil,
        snippetSize: Int64? = nil,
        multimodal: Bool? = nil,
        includeBinaryContent: Bool? = nil
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ContextModel {
        try await self.contract.chat.context(
            assistantName: self.assistantName,
            PineconeAssistantContracts.API.Chat.Request.Context(
                query: query,
                filter: filter,
                messages: messages,
                topK: topK,
                snippetSize: snippetSize,
                multimodal: multimodal,
                includeBinaryContent: includeBinaryContent
            )
        )
    }
}
