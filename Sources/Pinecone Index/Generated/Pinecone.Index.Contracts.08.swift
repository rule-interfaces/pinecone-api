import Coder_Macros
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
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: PineconeIndexContracts.API.Vectors.List.Request.GetQuery) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListResponse
        }
    }
}

extension PineconeIndexContracts.API.Vectors.List: HTTP.Interface {}

extension PineconeIndexContracts.API.Vectors.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vectors/list"
        HTTP.Query.form(PineconeIndexContracts.API.Vectors.List.Request.GetQuery.self)
    }
}

extension PineconeIndexContracts.API.Vectors.List {
    public enum Request {}
}

extension PineconeIndexContracts.API.Vectors.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?
        public var namespace: String?

        public init(prefix: String? = nil, limit: Int64? = nil, paginationToken: String? = nil, namespace: String? = nil) {
            self.prefix = prefix
            self.limit = limit
            self.paginationToken = paginationToken
            self.namespace = namespace
        }
    }
}
