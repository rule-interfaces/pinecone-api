public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API.Records {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            func upsert(namespace: String, _ request: [Pinecone.Index.UpsertRecord]) async throws(Pinecone.Index.Failure)
            func search(namespace: String, _ request: PineconeIndexContracts.API.Records.Namespaces.Request.Search) async throws(Pinecone.Index.Failure) -> Pinecone.Index.SearchRecordsResponse
        }
    }
}

extension PineconeIndexContracts.API.Records.Namespaces: HTTP.Interface {}

extension PineconeIndexContracts.API.Records.Namespaces.Upsert: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "records/namespaces"
        \.namespace
        "upsert"
        HTTP.Body.json([Pinecone.Index.UpsertRecord].self, type: "application", subtype: "x-ndjson")
    }
}

extension PineconeIndexContracts.API.Records.Namespaces.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "records/namespaces"
        \.namespace
        "search"
        HTTP.Body.json(PineconeIndexContracts.API.Records.Namespaces.Request.Search.self)
    }
}

extension PineconeIndexContracts.API.Records.Namespaces {
    public enum Request {}
}

extension PineconeIndexContracts.API.Records.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Query
        public var fields: [String]?
        public var rerank: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Rerank?

        public init(
            query: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Query,
            fields: [String]? = nil,
            rerank: PineconeIndexContracts.API.Records.Namespaces.Request.Search.Rerank? = nil
        ) {
            self.query = query
            self.fields = fields
            self.rerank = rerank
        }
    }
}

extension PineconeIndexContracts.API.Records.Namespaces.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var topK: Int32
        public var filter: JSON?
        public var inputs: JSON?
        public var vector: Pinecone.Index.SearchRecordsVector?
        public var id: String?
        public var matchTerms: Pinecone.Index.SearchMatchTerms?

        public init(topK: Int32, filter: JSON? = nil, inputs: JSON? = nil, vector: Pinecone.Index.SearchRecordsVector? = nil, id: String? = nil, matchTerms: Pinecone.Index.SearchMatchTerms? = nil) {
            self.topK = topK
            self.filter = filter
            self.inputs = inputs
            self.vector = vector
            self.id = id
            self.matchTerms = matchTerms
        }
    }
}

extension PineconeIndexContracts.API.Records.Namespaces.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rerank: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var rankFields: [String]
        public var topN: Int32?
        public var parameters: JSON?
        public var query: String?

        public init(model: String, rankFields: [String], topN: Int32? = nil, parameters: JSON? = nil, query: String? = nil) {
            self.model = model
            self.rankFields = rankFields
            self.topN = topN
            self.parameters = parameters
            self.query = query
        }
    }
}
