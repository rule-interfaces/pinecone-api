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
    public struct NamespaceAliases: NamespaceAliases.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeIndexContracts.API.NamespaceAliases.Request.ListQuery) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListNamespaceAliasesResult
            func create(_ request: PineconeIndexContracts.API.NamespaceAliases.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription
            func get(aliasName: String) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription
            func update(aliasName: String, _ request: PineconeIndexContracts.API.NamespaceAliases.Request.Update) async throws(Pinecone.Index.Failure) -> Pinecone.Index.NamespaceAliasDescription
            func delete(aliasName: String) async throws(Pinecone.Index.Failure) -> JSON
        }
    }
}

extension PineconeIndexContracts.API.NamespaceAliases: HTTP.Interface {}

extension PineconeIndexContracts.API.NamespaceAliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "namespace-aliases"
        HTTP.Query.form(PineconeIndexContracts.API.NamespaceAliases.Request.ListQuery.self)
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespace-aliases"
        HTTP.Body.json(PineconeIndexContracts.API.NamespaceAliases.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "namespace-aliases"
        \.aliasName
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "namespace-aliases"
        \.aliasName
        HTTP.Body.json(PineconeIndexContracts.API.NamespaceAliases.Request.Update.self)
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "namespace-aliases"
        \.aliasName
    }
}

extension PineconeIndexContracts.API.NamespaceAliases {
    public enum Request {}
}

extension PineconeIndexContracts.API.NamespaceAliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        @Named("paginationToken")
        public var paginationToken: String?
        public var prefix: String?
        public var targetNamespace: String?

        public init(limit: Int32? = nil, paginationToken: String? = nil, prefix: String? = nil, targetNamespace: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
            self.prefix = prefix
            self.targetNamespace = targetNamespace
        }
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var targetNamespace: String

        public init(name: String, targetNamespace: String) {
            self.name = name
            self.targetNamespace = targetNamespace
        }
    }
}

extension PineconeIndexContracts.API.NamespaceAliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var targetNamespace: String

        public init(targetNamespace: String) {
            self.targetNamespace = targetNamespace
        }
    }
}
