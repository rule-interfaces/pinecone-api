import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SourceMetadata: SourceMetadata.Interface, Sendable {
        public protocol Interface {
            func replace(
                slug: String,
                _ request: [String: JSON]
            ) async throws(Pinecone.Nexus.Failure) -> HTTP.Reply.Message<PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders, Pinecone.Nexus.PutSourceMetadataResult>
            func get(slug: String, path: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadata
        }
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.SourceMetadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/contexts"
        \.slug
        "source-metadata"
        HTTP.Body.json([String: JSON].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Pinecone.Nexus.PutSourceMetadataResult.Codec>
            >,
            Pinecone.Nexus.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Pinecone.Nexus.PutSourceMetadataResult.coder)),
            or: Pinecone.Nexus.Failure.refusal
        )
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "source-metadata"
        \.path
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata {
    public enum Reply {}
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadata.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
