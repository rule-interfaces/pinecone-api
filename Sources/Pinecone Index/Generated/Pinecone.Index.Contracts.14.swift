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
    public struct Fetch: Fetch.Interface, Sendable {
        public protocol Interface {
            func create(namespace: String, _ request: PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Fetch: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.Fetch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/fetch"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Fetch {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.Fetch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        public var filter: JSON?
        public var includeFields: [String]?
        public var paginationToken: String?
        public var limit: Int32?

        public init(ids: [String]? = nil, filter: JSON? = nil, includeFields: [String]? = nil, paginationToken: String? = nil, limit: Int32? = nil) {
            self.ids = ids
            self.filter = filter
            self.includeFields = includeFields
            self.paginationToken = paginationToken
            self.limit = limit
        }
    }
}
