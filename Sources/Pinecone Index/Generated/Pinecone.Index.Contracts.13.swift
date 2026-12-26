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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                namespace: String,
                _ request: PineconeIndexContracts.API.Namespaces.Documents.Search.Request.Create
            ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.SearchDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Search: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/search"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.Search.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Search {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scoreBy: [Pinecone.Index.DocumentScoringMethod]
        public var topK: Int32
        public var fusion: Pinecone.Index.DocumentSearchFusion?
        public var includeFields: [String]?
        public var filter: JSON?

        public init(scoreBy: [Pinecone.Index.DocumentScoringMethod], topK: Int32, fusion: Pinecone.Index.DocumentSearchFusion? = nil, includeFields: [String]? = nil, filter: JSON? = nil) {
            self.scoreBy = scoreBy
            self.topK = topK
            self.fusion = fusion
            self.includeFields = includeFields
            self.filter = filter
        }
    }
}
