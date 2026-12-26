import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Assistant_Types

extension PineconeAssistantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(assistantName: String, _ query: PineconeAssistantContracts.API.Files.Request.ListQuery) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ListFilesResult
            func upload(
                assistantName: String,
                _ query: PineconeAssistantContracts.API.Files.Request.UploadQuery,
                _ request: PineconeAssistantContracts.API.Files.Request.Upload
            ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.UploadHeaders, Pinecone.Assistant.OperationModel>
            func get(
                assistantName: String,
                assistantFileId: String,
                _ query: PineconeAssistantContracts.API.Files.Request.GetQuery
            ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.AssistantFileModel
            func replace(
                assistantName: String,
                assistantFileId: String,
                _ query: PineconeAssistantContracts.API.Files.Request.ReplaceQuery,
                _ request: PineconeAssistantContracts.API.Files.Request.Replace
            ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders, Pinecone.Assistant.OperationModel>
            func delete(
                assistantName: String,
                assistantFileId: String
            ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.DeleteHeaders, Pinecone.Assistant.OperationModel?>
        }
    }
}

extension PineconeAssistantContracts.API.Files: HTTP.Interface {}

extension PineconeAssistantContracts.API.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files"
        \.assistantName
        HTTP.Query.form(PineconeAssistantContracts.API.Files.Request.ListQuery.self)
    }
}

extension PineconeAssistantContracts.API.Files.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files"
        \.assistantName
        HTTP.Query.form(PineconeAssistantContracts.API.Files.Request.UploadQuery.self)
        HTTP.Body.multipart(PineconeAssistantContracts.API.Files.Request.Upload.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, PineconeAssistantContracts.API.Files.Reply.UploadHeaders>, HTTP.Reply.JSON<Pinecone.Assistant.OperationModel.Codec>>,
            Pinecone.Assistant.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(PineconeAssistantContracts.API.Files.Reply.UploadHeaders.self), HTTP.Reply.JSON(Pinecone.Assistant.OperationModel.coder)),
            or: Pinecone.Assistant.Failure.refusal
        )
    }
}

extension PineconeAssistantContracts.API.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files"
        \.assistantName
        \.assistantFileId
        HTTP.Query.form(PineconeAssistantContracts.API.Files.Request.GetQuery.self)
    }
}

extension PineconeAssistantContracts.API.Files.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "files"
        \.assistantName
        \.assistantFileId
        HTTP.Query.form(PineconeAssistantContracts.API.Files.Request.ReplaceQuery.self)
        HTTP.Body.multipart(PineconeAssistantContracts.API.Files.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders>, HTTP.Reply.JSON<Pinecone.Assistant.OperationModel.Codec>>,
            Pinecone.Assistant.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Pinecone.Assistant.OperationModel.coder)),
            or: Pinecone.Assistant.Failure.refusal
        )
    }
}

extension PineconeAssistantContracts.API.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "files"
        \.assistantName
        \.assistantFileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, PineconeAssistantContracts.API.Files.Reply.DeleteHeaders>,
                HTTP.Reply.Optional<HTTP.Reply.JSON<Pinecone.Assistant.OperationModel.Codec>>
            >,
            Pinecone.Assistant.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(PineconeAssistantContracts.API.Files.Reply.DeleteHeaders.self), HTTP.Reply.Optional(HTTP.Reply.JSON(Pinecone.Assistant.OperationModel.coder))),
            or: Pinecone.Assistant.Failure.refusal
        )
    }
}

extension PineconeAssistantContracts.API.Files {
    public enum Request {}
}

extension PineconeAssistantContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        public var limit: Int64?
        public var paginationToken: String?

        public init(filter: String? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.filter = filter
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form.Coded {
        public var multimodal: String?

        public init(multimodal: String? = nil) {
            self.multimodal = multimodal
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var metadata: String?

        public init(file: HTTP.Body.Multipart.File, metadata: String? = nil) {
            self.file = file
            self.metadata = metadata
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeUrl: String?

        public init(includeUrl: String? = nil) {
            self.includeUrl = includeUrl
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var multimodal: String?

        public init(multimodal: String? = nil) {
            self.multimodal = multimodal
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var metadata: String?

        public init(file: HTTP.Body.Multipart.File, metadata: String? = nil) {
            self.file = file
            self.metadata = metadata
        }
    }
}

extension PineconeAssistantContracts.API.Files {
    public enum Reply {}
}

extension PineconeAssistantContracts.API.Files.Reply {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeAssistantContracts.API.Files.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeAssistantContracts.API.Files.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, metadata: values.metadata)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension PineconeAssistantContracts.API.Files.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: String?

        public init(metadata: String? = nil) {
            self.metadata = metadata
        }
    }
}

extension PineconeAssistantContracts.API.Files.Reply.UploadHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeAssistantContracts.API.Files.Reply.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeAssistantContracts.API.Files.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, metadata: values.metadata)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension PineconeAssistantContracts.API.Files.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: String?

        public init(metadata: String? = nil) {
            self.metadata = metadata
        }
    }
}

extension PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension PineconeAssistantContracts.API.Files.Reply.DeleteHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PineconeAssistantContracts.API.Files.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
