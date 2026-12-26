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
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Pinecone.Failure) -> Pinecone.CollectionList
            func create(_ request: PineconeContracts.API.Collections.Request.Create) async throws(Pinecone.Failure) -> Pinecone.CollectionModel
            func get(collectionName: String) async throws(Pinecone.Failure) -> Pinecone.CollectionModel
            func delete(collectionName: String) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Collections: HTTP.Interface {}

extension PineconeContracts.API.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
    }
}

extension PineconeContracts.API.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "collections"
        HTTP.Body.json(PineconeContracts.API.Collections.Request.Create.self)
    }
}

extension PineconeContracts.API.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
    }
}

extension PineconeContracts.API.Collections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
    }
}

extension PineconeContracts.API.Collections {
    public enum Request {}
}

extension PineconeContracts.API.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var source: String

        public init(name: String, source: String) {
            self.name = name
            self.source = source
        }
    }
}
