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
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func create(
                namespace: String,
                _ request: PineconeIndexContracts.API.Namespaces.Documents.Update.Request.Create
            ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpdateDocumentsResult
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Update: HTTP.Interface {}

extension PineconeIndexContracts.API.Namespaces.Documents.Update.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "namespaces"
        \.namespace
        "documents/update"
        HTTP.Body.json(PineconeIndexContracts.API.Namespaces.Documents.Update.Request.Create.self)
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents.Update {
    public enum Request {}
}

extension PineconeIndexContracts.API.Namespaces.Documents.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documents: [Pinecone.Index.UpdateDocumentRecord]?
        public var filter: JSON?
        public var setFields: [String: JSON]?
        public var removeFields: [String]?

        public init(documents: [Pinecone.Index.UpdateDocumentRecord]? = nil, filter: JSON? = nil, setFields: [String: JSON]? = nil, removeFields: [String]? = nil) {
            self.documents = documents
            self.filter = filter
            self.setFields = setFields
            self.removeFields = removeFields
        }
    }
}
