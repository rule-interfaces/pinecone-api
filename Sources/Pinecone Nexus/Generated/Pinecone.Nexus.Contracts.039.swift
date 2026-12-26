public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Tasks.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func get(id: String, path: String) async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders, [Byte]>
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files.Read: HTTP.Interface {}

extension PineconeNexusContracts.API.Tasks.Files.Read.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        \.id
        "files/read"
        \.path
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders>, HTTP.Reply.Octets>, Pinecone.Nexus.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Pinecone.Nexus.Failure.refusal)
    }
}

extension PineconeNexusContracts.API.Tasks.Files.Read {
    public enum Reply {}
}

extension PineconeNexusContracts.API.Tasks.Files.Read.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNexusFileSize: Int64?
        public var xNexusStale: String?

        public init(xNexusFileSize: Int64? = nil, xNexusStale: String? = nil) {
            self.xNexusFileSize = xNexusFileSize
            self.xNexusStale = xNexusStale
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders {
    public static var names: [String] { ["x-nexus-file-size", "x-nexus-stale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNexusFileSize: values.xNexusFileSize, xNexusStale: values.xNexusStale)
    }

    public var values: Values { .init(xNexusFileSize: xNexusFileSize, xNexusStale: xNexusStale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeNexusContracts.API.Tasks.Files.Read.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-nexus-file-size")
        public var xNexusFileSize: Int64?
        @Named("x-nexus-stale")
        public var xNexusStale: String?

        public init(xNexusFileSize: Int64? = nil, xNexusStale: String? = nil) {
            self.xNexusFileSize = xNexusFileSize
            self.xNexusStale = xNexusStale
        }
    }
}
