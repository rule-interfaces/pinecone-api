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

extension PineconeAssistantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var chat: PineconeAssistantContracts.API.Chat.Chat { get }
            func createStream(
                assistantName: String,
                _ request: PineconeAssistantContracts.API.Chat.Request.Create
            ) async throws(Pinecone.Assistant.Failure) -> Async.Sequence.Witness<Pinecone.Assistant.StreamChatChunkModel, Pinecone.Assistant.Failure>
            func create(assistantName: String, _ request: PineconeAssistantContracts.API.Chat.Request.Create) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ChatModel
            func context(assistantName: String, _ request: PineconeAssistantContracts.API.Chat.Request.Context) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ContextModel
        }
    }
}

extension PineconeAssistantContracts.API.Chat: HTTP.Interface {}

extension PineconeAssistantContracts.API.Chat.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.assistantName
        HTTP.Body.json(PineconeAssistantContracts.API.Chat.Request.Create.self, marking: "stream", as: false)
    }
}

extension PineconeAssistantContracts.API.Chat.CreateStream: HTTP.Streaming {
    public typealias Part = Pinecone.Assistant.StreamChatChunkModel

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.assistantName
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(PineconeAssistantContracts.API.Chat.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["message_end"])) }
}

extension PineconeAssistantContracts.API.Chat.Context: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.assistantName
        "context"
        HTTP.Body.json(PineconeAssistantContracts.API.Chat.Request.Context.self)
    }
}

extension PineconeAssistantContracts.API.Chat {
    public enum Request {}
}

extension PineconeAssistantContracts.API.Chat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Pinecone.Assistant.MessageModel]
        public var model: String?
        public var temperature: Double?
        public var filter: JSON?
        public var jsonResponse: Bool?
        public var includeHighlights: Bool?
        public var contextOptions: Pinecone.Assistant.ContextOptionsModel?

        public init(
            messages: [Pinecone.Assistant.MessageModel],
            model: String? = nil,
            temperature: Double? = nil,
            filter: JSON? = nil,
            jsonResponse: Bool? = nil,
            includeHighlights: Bool? = nil,
            contextOptions: Pinecone.Assistant.ContextOptionsModel? = nil
        ) {
            self.messages = messages
            self.model = model
            self.temperature = temperature
            self.filter = filter
            self.jsonResponse = jsonResponse
            self.includeHighlights = includeHighlights
            self.contextOptions = contextOptions
        }
    }
}

extension PineconeAssistantContracts.API.Chat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var filter: JSON?
        public var messages: [Pinecone.Assistant.MessageModel]?
        public var topK: Int64?
        public var snippetSize: Int64?
        public var multimodal: Bool?
        public var includeBinaryContent: Bool?

        public init(
            query: String? = nil,
            filter: JSON? = nil,
            messages: [Pinecone.Assistant.MessageModel]? = nil,
            topK: Int64? = nil,
            snippetSize: Int64? = nil,
            multimodal: Bool? = nil,
            includeBinaryContent: Bool? = nil
        ) {
            self.query = query
            self.filter = filter
            self.messages = messages
            self.topK = topK
            self.snippetSize = snippetSize
            self.multimodal = multimodal
            self.includeBinaryContent = includeBinaryContent
        }
    }
}
