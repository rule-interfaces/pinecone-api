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

extension PineconeNexusContracts.API.Tasks.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(id: String, path: String, _ query: PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdPathQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileListing
            func list(id: String, _ query: PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileListing
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files.List: HTTP.Interface {}

extension PineconeNexusContracts.API.Tasks.Files.List.ListIdPath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        \.id
        "files/list"
        \.path
        HTTP.Query.form(PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdPathQuery.self)
    }
}

extension PineconeNexusContracts.API.Tasks.Files.List.ListIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        \.id
        "files/list"
        HTTP.Query.form(PineconeNexusContracts.API.Tasks.Files.List.Request.ListIdQuery.self)
    }
}

extension PineconeNexusContracts.API.Tasks.Files.List {
    public enum Request {}
}

extension PineconeNexusContracts.API.Tasks.Files.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdPathQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
