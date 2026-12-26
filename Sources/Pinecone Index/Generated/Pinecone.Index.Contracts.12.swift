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
    public struct Upsert: Upsert.Interface, Sendable {
        public protocol Interface {
            func create(
                namespace: String,
                _ request: PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request.Create
            ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpsertDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Upsert: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.Upsert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/upsert"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Upsert {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.Upsert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documents: [Pinecone.Index.DocumentRecord]

        public init(documents: [Pinecone.Index.DocumentRecord]) {
            self.documents = documents
        }
    }
}
