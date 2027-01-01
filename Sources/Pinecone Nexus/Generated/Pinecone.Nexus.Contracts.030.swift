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
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ request: PineconeNexusContracts.API.Query.Request.Create
            ) async throws(Pinecone.Nexus.Failure) -> Async.Sequence.Witness<Pinecone.Nexus.QueryStream, Pinecone.Nexus.Failure>
            func create(_ request: PineconeNexusContracts.API.Query.Request.Create) async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Pinecone.Nexus.Query>
        }
    }
}

extension PineconeNexusContracts.API.Query: HTTP.Interface {}

extension PineconeNexusContracts.API.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/query"
        HTTP.Body.json(PineconeNexusContracts.API.Query.Request.Create.self, marking: "stream", as: false)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Pinecone.Nexus.Query.Codec>>, Pinecone.Nexus.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Pinecone.Nexus.Query.coder)), or: Pinecone.Nexus.Failure.refusal)
    }
}

extension PineconeNexusContracts.API.Query.CreateStream: HTTP.Streaming {
    public typealias Part = Pinecone.Nexus.QueryStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/query"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(PineconeNexusContracts.API.Query.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("object", ["query"])) }
}

extension PineconeNexusContracts.API.Query {
    public enum Request {}
}

extension PineconeNexusContracts.API.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ask: String
        public var scope: [String]?
        public var sessionId: String?
        public var previousQueryId: String?
        public var workflow: String?
        public var systemPrompt: String?
        public var guardrails: String?
        public var shape: JSON?
        public var model: String?
        public var models: [String]?
        public var tools: [String]?
        public var filter: JSON?
        public var background: Bool?
        public var timeoutSeconds: Int64?
        public var maxSteps: Int64?
        public var thinkingLevel: String?
        public var compose: Bool?
        public var retrievalOnly: Bool?
        public var pointersOnly: Bool?
        public var chunksOnly: Bool?
        public var artifactsOnly: Bool?
        public var maxRetrieved: Int64?
        public var maxRetrievedChars: Int64?
        public var comparisonGroup: String?

        public init(
            ask: String,
            scope: [String]? = nil,
            sessionId: String? = nil,
            previousQueryId: String? = nil,
            workflow: String? = nil,
            systemPrompt: String? = nil,
            guardrails: String? = nil,
            shape: JSON? = nil,
            model: String? = nil,
            models: [String]? = nil,
            tools: [String]? = nil,
            filter: JSON? = nil,
            background: Bool? = nil,
            timeoutSeconds: Int64? = nil,
            maxSteps: Int64? = nil,
            thinkingLevel: String? = nil,
            compose: Bool? = nil,
            retrievalOnly: Bool? = nil,
            pointersOnly: Bool? = nil,
            chunksOnly: Bool? = nil,
            artifactsOnly: Bool? = nil,
            maxRetrieved: Int64? = nil,
            maxRetrievedChars: Int64? = nil,
            comparisonGroup: String? = nil
        ) {
            self.ask = ask
            self.scope = scope
            self.sessionId = sessionId
            self.previousQueryId = previousQueryId
            self.workflow = workflow
            self.systemPrompt = systemPrompt
            self.guardrails = guardrails
            self.shape = shape
            self.model = model
            self.models = models
            self.tools = tools
            self.filter = filter
            self.background = background
            self.timeoutSeconds = timeoutSeconds
            self.maxSteps = maxSteps
            self.thinkingLevel = thinkingLevel
            self.compose = compose
            self.retrievalOnly = retrievalOnly
            self.pointersOnly = pointersOnly
            self.chunksOnly = chunksOnly
            self.artifactsOnly = artifactsOnly
            self.maxRetrieved = maxRetrieved
            self.maxRetrievedChars = maxRetrievedChars
            self.comparisonGroup = comparisonGroup
        }
    }
}
