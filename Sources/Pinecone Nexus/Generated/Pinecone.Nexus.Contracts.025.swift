public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(slug: String, _ query: PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DirListing
            func list(
                slug: String,
                path: String,
                _ query: PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugPathQuery
            ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DirListing
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.List: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "knowledge/list"
        HTTP.Query.form(PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugQuery.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.List.ListSlugPath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "knowledge/list"
        \.path
        HTTP.Query.form(PineconeNexusContracts.API.Contexts.Knowledge.List.Request.ListSlugPathQuery.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.List {
    public enum Request {}
}

extension PineconeNexusContracts.API.Contexts.Knowledge.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSlugQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSlugPathQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
