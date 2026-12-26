import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Workspaces.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.WorkspaceList
            func create(_ request: PineconeContracts.API.Workspaces.Request.Create) async throws(Pinecone.Failure) -> Pinecone.WorkspaceModel
            func get(workspaceName: String) async throws(Pinecone.Failure) -> Pinecone.WorkspaceModel
            func delete(workspaceName: String) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Workspaces: HTTP.Interface {}

extension PineconeContracts.API.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        HTTP.Query.form(PineconeContracts.API.Workspaces.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "workspaces"
        HTTP.Body.json(PineconeContracts.API.Workspaces.Request.Create.self)
    }
}

extension PineconeContracts.API.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        \.workspaceName
    }
}

extension PineconeContracts.API.Workspaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "workspaces"
        \.workspaceName
    }
}

extension PineconeContracts.API.Workspaces {
    public enum Request {}
}

extension PineconeContracts.API.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(limit: Int64? = nil, paginationToken: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spec: Pinecone.WorkspaceSpec

        public init(name: String, spec: Pinecone.WorkspaceSpec) {
            self.name = name
            self.spec = spec
        }
    }
}
