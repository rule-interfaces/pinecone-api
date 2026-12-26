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
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var files: PineconeNexusContracts.API.Tasks.Files { get }
            func list(_ query: PineconeNexusContracts.API.Tasks.Request.ListQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskList
            func get(id: String, _ query: PineconeNexusContracts.API.Tasks.Request.GetQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskResponse
            func delete(id: String, _ request: PineconeNexusContracts.API.Tasks.Request.Delete) async throws(Pinecone.Nexus.Failure)
        }
    }
}

extension PineconeNexusContracts.API.Tasks: HTTP.Interface {}

extension PineconeNexusContracts.API.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        HTTP.Query.form(PineconeNexusContracts.API.Tasks.Request.ListQuery.self)
    }
}

extension PineconeNexusContracts.API.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        \.id
        HTTP.Query.form(PineconeNexusContracts.API.Tasks.Request.GetQuery.self)
    }
}

extension PineconeNexusContracts.API.Tasks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/tasks"
        \.id
        HTTP.Body.json(PineconeNexusContracts.API.Tasks.Request.Delete.self)
    }
}

extension PineconeNexusContracts.API.Tasks {
    public enum Request {}
}

extension PineconeNexusContracts.API.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workflow: String?
        public var state: String?
        public var context: String?
        public var q: String?
        public var limit: Int64?
        public var page: Int64?
        public var offset: Int64?

        public init(workflow: String? = nil, state: String? = nil, context: String? = nil, q: String? = nil, limit: Int64? = nil, page: Int64? = nil, offset: Int64? = nil) {
            self.workflow = workflow
            self.state = state
            self.context = context
            self.q = q
            self.limit = limit
            self.page = page
            self.offset = offset
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var stepsLimit: Int64?

        public init(stepsLimit: Int64? = nil) {
            self.stepsLimit = stepsLimit
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var target: String?
        public var pineconeApiKey: String?
        public var userToken: String?

        public init(reason: String? = nil, target: String? = nil, pineconeApiKey: String? = nil, userToken: String? = nil) {
            self.reason = reason
            self.target = target
            self.pineconeApiKey = pineconeApiKey
            self.userToken = userToken
        }
    }
}
