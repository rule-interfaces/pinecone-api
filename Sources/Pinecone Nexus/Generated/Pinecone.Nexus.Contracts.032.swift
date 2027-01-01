public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ headers: PineconeNexusContracts.API.Queries.Events.Request.GetHeaders
            ) async throws(Pinecone.Nexus.Failure) -> Async.Sequence.Witness<Pinecone.Nexus.QueryStream, Pinecone.Nexus.Failure>
        }
    }
}

extension PineconeNexusContracts.API.Queries.Events: HTTP.Interface {}

extension PineconeNexusContracts.API.Queries.Events.Get: HTTP.Streaming {
    public typealias Part = Pinecone.Nexus.QueryStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/queries"
        \.id
        "events"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(PineconeNexusContracts.API.Queries.Events.Request.GetHeaders.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("object", ["query"])) }
}

extension PineconeNexusContracts.API.Queries.Events {
    public enum Request {}
}

extension PineconeNexusContracts.API.Queries.Events.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var lastEventId: String?

        public init(lastEventId: String? = nil) {
            self.lastEventId = lastEventId
        }
    }
}

extension PineconeNexusContracts.API.Queries.Events.Request.GetHeaders {
    public static var names: [String] { ["Last-Event-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(lastEventId: values.lastEventId)
    }

    public var values: Values { .init(lastEventId: lastEventId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeNexusContracts.API.Queries.Events.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Last-Event-ID")
        public var lastEventId: String?

        public init(lastEventId: String? = nil) {
            self.lastEventId = lastEventId
        }
    }
}
