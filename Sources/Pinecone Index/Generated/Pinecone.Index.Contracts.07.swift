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
    public struct FetchByMetadata: FetchByMetadata.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeIndexContracts.API.Vectors.FetchByMetadata.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchByMetadataResponse
        }
    }
}

extension PineconeIndexContracts.API.Vectors.FetchByMetadata: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.FetchByMetadata.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vectors/fetch_by_metadata"
        HTTP.Body.json(PineconeIndexContracts.API.Vectors.FetchByMetadata.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Vectors.FetchByMetadata {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.FetchByMetadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filter: JSON
        public var namespace: String?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(filter: JSON, namespace: String? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.filter = filter
            self.namespace = namespace
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}
