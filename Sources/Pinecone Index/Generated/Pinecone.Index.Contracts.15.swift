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
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                namespace: String,
                _ request: PineconeIndexContracts.API.Namespaces.Documents.Delete.Request.Create
            ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.DeleteDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Delete: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/delete"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.Delete.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Delete {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        public var filter: JSON?
        public var deleteAll: Bool?

        public init(ids: [String]? = nil, filter: JSON? = nil, deleteAll: Bool? = nil) {
            self.ids = ids
            self.filter = filter
            self.deleteAll = deleteAll
        }
    }
}
