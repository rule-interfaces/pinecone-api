public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            var trace: PineconeNexusContracts.API.Queries.Trace { get }
            var events: PineconeNexusContracts.API.Queries.Events { get }
            func get(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Query
            func cancel(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Query
            func feedback(id: String, _ request: PineconeNexusContracts.API.Queries.Request.Feedback) async throws(Pinecone.Nexus.Failure)
        }
    }
}

extension PineconeNexusContracts.API.Queries: HTTP.Interface {}

extension PineconeNexusContracts.API.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/queries"
        \.id
    }
}

extension PineconeNexusContracts.API.Queries.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/queries"
        \.id
        "cancel"
    }
}

extension PineconeNexusContracts.API.Queries.Feedback: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/queries"
        \.id
        "feedback"
        HTTP.Body.json(PineconeNexusContracts.API.Queries.Request.Feedback.self)
    }
}

extension PineconeNexusContracts.API.Queries {
    public enum Request {}
}

extension PineconeNexusContracts.API.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var rating: String
        public var comment: String?

        public init(rating: String, comment: String? = nil) {
            self.rating = rating
            self.comment = comment
        }
    }
}
