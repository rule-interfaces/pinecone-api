public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rerank: Rerank.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeContracts.API.Rerank.Request.Create) async throws(Pinecone.Failure) -> Pinecone.RerankResult
        }
    }
}

extension PineconeContracts.API.Rerank: HTTP.Interface {}

extension PineconeContracts.API.Rerank.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rerank"
        HTTP.Body.json(PineconeContracts.API.Rerank.Request.Create.self)
    }
}

extension PineconeContracts.API.Rerank {
    public enum Request {}
}

extension PineconeContracts.API.Rerank.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var query: String
        public var documents: [JSON]
        public var topN: Int64?
        public var returnDocuments: Bool?
        public var rankFields: [String]?
        public var parameters: JSON?

        public init(model: String, query: String, documents: [JSON], topN: Int64? = nil, returnDocuments: Bool? = nil, rankFields: [String]? = nil, parameters: JSON? = nil) {
            self.model = model
            self.query = query
            self.documents = documents
            self.topN = topN
            self.returnDocuments = returnDocuments
            self.rankFields = rankFields
            self.parameters = parameters
        }
    }
}
