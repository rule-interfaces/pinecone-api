public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Index_Types

extension PineconeIndexContracts.API.Vectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fetch: Fetch.Interface, Sendable {
        public protocol Interface {
            func get(_ query: PineconeIndexContracts.API.Vectors.Fetch.Request.GetQuery) async throws(Pinecone.Index.Failure) -> Pinecone.Index.FetchResponse
        }
    }
}

extension PineconeIndexContracts.API.Vectors.Fetch: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.Fetch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vectors/fetch"
        HTTP.Query.form(PineconeIndexContracts.API.Vectors.Fetch.Request.GetQuery.self).atLeast(1, "ids") { $0.ids.count }
    }
}

extension PineconeIndexContracts.API.Vectors.Fetch {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.Fetch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]
        public var namespace: String?

        public init(ids: [String], namespace: String? = nil) {
            self.ids = ids
            self.namespace = namespace
        }
    }
}
