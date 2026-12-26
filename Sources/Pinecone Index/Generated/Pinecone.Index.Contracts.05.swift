import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API.Vectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeIndexContracts.API.Vectors.Delete.Request.Create) async throws(Pinecone.Index.Failure) -> JSON
        }
    }
}

extension PineconeIndexContracts.API.Vectors.Delete: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vectors/delete"
        HTTP.Body.json(PineconeIndexContracts.API.Vectors.Delete.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Vectors.Delete {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        @Named("deleteAll")
        public var deleteAll: Bool?
        public var namespace: String?
        public var filter: JSON?

        public init(ids: [String]? = nil, deleteAll: Bool? = nil, namespace: String? = nil, filter: JSON? = nil) {
            self.ids = ids
            self.deleteAll = deleteAll
            self.namespace = namespace
            self.filter = filter
        }
    }
}
