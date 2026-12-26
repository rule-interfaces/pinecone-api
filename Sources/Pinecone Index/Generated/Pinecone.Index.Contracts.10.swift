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
    public struct Upsert: Upsert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeIndexContracts.API.Vectors.Upsert.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpsertResponse
        }
    }
}

extension PineconeIndexContracts.API.Vectors.Upsert: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.Upsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vectors/upsert"
        HTTP.Body.json(PineconeIndexContracts.API.Vectors.Upsert.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Vectors.Upsert {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.Upsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var vectors: [Pinecone.Index.Vector]
        public var namespace: String?

        public init(vectors: [Pinecone.Index.Vector], namespace: String? = nil) {
            self.vectors = vectors
            self.namespace = namespace
        }
    }
}
