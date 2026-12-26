import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var documents: PineconeIndexContracts.API.Namespaces.Documents { get }
            func list(_ query: PineconeIndexContracts.API.Namespaces.Request.ListQuery) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListNamespacesResponse
            func create(_ request: PineconeIndexContracts.API.Namespaces.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceDescription
            func get(namespace: String) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceDescription
            func delete(namespace: String) async throws(Pinecone.Index.Failure) -> JSON
        }
    }
}

extension PineconeIndexContracts.API.Namespaces: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "namespaces"
        HTTP.Query.form(PineconeIndexContracts.API.Namespaces.Request.ListQuery.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "namespaces"
        \.namespace
    }
}

extension PineconeIndexContracts.API.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "namespaces"
        \.namespace
    }
}

extension PineconeIndexContracts.API.Namespaces {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        @Named("paginationToken")
        public var paginationToken: String?
        public var prefix: String?

        public init(limit: Int32? = nil, paginationToken: String? = nil, prefix: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
            self.prefix = prefix
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schema: Pinecone.Index.MetadataSchema?

        public init(name: String, schema: Pinecone.Index.MetadataSchema? = nil) {
            self.name = name
            self.schema = schema
        }
    }
}
