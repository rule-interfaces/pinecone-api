import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeIndexContracts.API.Query.Request.Create) async throws(Pinecone.Index.Failure) -> Pinecone.Index.QueryResponse
        }
    }
}

extension PineconeIndexContracts.API.Query: HTTP.Interface {}

extension PineconeIndexContracts.API.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "query"
        HTTP.Body.json(PineconeIndexContracts.API.Query.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Query {
    public enum Request {}
}

extension PineconeIndexContracts.API.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("topK")
        public var topK: Int64
        public var namespace: String?
        public var filter: JSON?
        @Named("includeValues")
        public var includeValues: Bool?
        @Named("includeMetadata")
        public var includeMetadata: Bool?
        public var vector: [Double]?
        @Named("sparseVector")
        public var sparseVector: Pinecone.Index.SparseValues?
        public var id: String?
        @Named("scanFactor")
        public var scanFactor: Double?
        @Named("maxCandidates")
        public var maxCandidates: Int64?

        public init(
            topK: Int64,
            namespace: String? = nil,
            filter: JSON? = nil,
            includeValues: Bool? = nil,
            includeMetadata: Bool? = nil,
            vector: [Double]? = nil,
            sparseVector: Pinecone.Index.SparseValues? = nil,
            id: String? = nil,
            scanFactor: Double? = nil,
            maxCandidates: Int64? = nil
        ) {
            self.topK = topK
            self.namespace = namespace
            self.filter = filter
            self.includeValues = includeValues
            self.includeMetadata = includeMetadata
            self.vector = vector
            self.sparseVector = sparseVector
            self.id = id
            self.scanFactor = scanFactor
            self.maxCandidates = maxCandidates
        }
    }
}
