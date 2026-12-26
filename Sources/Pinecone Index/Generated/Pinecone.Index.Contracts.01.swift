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

extension PineconeIndexContracts.API.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeIndexContracts.API.Bulk.Imports.Request.ListQuery) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListImportsResponse
            func create(_ request: PineconeIndexContracts.API.Bulk.Imports.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.StartImportResponse
            func get(id: String) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ImportModel
            func delete(id: String) async throws(Pinecone.Index.Failure) -> JSON
        }
    }
}

extension PineconeIndexContracts.API.Bulk.Imports: HTTP.Interface {}

extension PineconeIndexContracts.API.Bulk.Imports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bulk/imports"
        HTTP.Query.form(PineconeIndexContracts.API.Bulk.Imports.Request.ListQuery.self)
    }
}

extension PineconeIndexContracts.API.Bulk.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bulk/imports"
        HTTP.Body.json(PineconeIndexContracts.API.Bulk.Imports.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Bulk.Imports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bulk/imports"
        \.id
    }
}

extension PineconeIndexContracts.API.Bulk.Imports.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bulk/imports"
        \.id
    }
}

extension PineconeIndexContracts.API.Bulk.Imports {
    public enum Request {}
}

extension PineconeIndexContracts.API.Bulk.Imports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(limit: Int32? = nil, paginationToken: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeIndexContracts.API.Bulk.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("integrationId")
        public var integrationId: String?
        @Named("errorMode")
        public var errorMode: Pinecone.Index.ImportErrorMode?

        public init(uri: String, integrationId: String? = nil, errorMode: Pinecone.Index.ImportErrorMode? = nil) {
            self.uri = uri
            self.integrationId = integrationId
            self.errorMode = errorMode
        }
    }
}
