public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API.Namespaces.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func create(namespace: String, _ request: PineconeIndexContracts.API.Namespaces.Documents.List.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.List: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.List.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/list"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.List.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.List {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var limit: Int32?
        public var paginationToken: String?

        public init(prefix: String? = nil, limit: Int32? = nil, paginationToken: String? = nil) {
            self.prefix = prefix
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}
