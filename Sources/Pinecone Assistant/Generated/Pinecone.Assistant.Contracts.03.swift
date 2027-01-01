public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Assistant_Types

extension PineconeAssistantContracts.API.Chat.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                assistantName: String,
                _ request: PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create
            ) async throws(Pinecone.Assistant.Failure) -> Async.Sequence.Witness<Pinecone.Assistant.StreamChatCompletionChunkModel, Pinecone.Assistant.Failure>
            func create(
                assistantName: String,
                _ request: PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create
            ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ChatCompletionModel
        }
    }
}

extension PineconeAssistantContracts.API.Chat.Chat.Completions: HTTP.Interface {}

extension PineconeAssistantContracts.API.Chat.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.assistantName
        "chat/completions"
        HTTP.Body.json(PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension PineconeAssistantContracts.API.Chat.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Pinecone.Assistant.StreamChatCompletionChunkModel

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.assistantName
        "chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(PineconeAssistantContracts.API.Chat.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension PineconeAssistantContracts.API.Chat.Chat.Completions {
    public enum Request {}
}

extension PineconeAssistantContracts.API.Chat.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Pinecone.Assistant.MessageModel]
        public var model: String?
        public var temperature: Double?
        public var filter: JSON?

        public init(messages: [Pinecone.Assistant.MessageModel], model: String? = nil, temperature: Double? = nil, filter: JSON? = nil) {
            self.messages = messages
            self.model = model
            self.temperature = temperature
            self.filter = filter
        }
    }
}
