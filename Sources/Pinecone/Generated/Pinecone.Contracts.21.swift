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
    public struct Assistants: Assistants.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Assistants.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.ListAssistantsResult
            func create(_ request: PineconeContracts.API.Assistants.Request.Create) async throws(Pinecone.Failure) -> Pinecone.AssistantModel
            func get(assistantName: String) async throws(Pinecone.Failure) -> Pinecone.AssistantModel
            func update(assistantName: String, _ request: PineconeContracts.API.Assistants.Request.Update) async throws(Pinecone.Failure) -> Pinecone.UpdateAssistantResult
            func delete(assistantName: String) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.Assistants: HTTP.Interface {}

extension PineconeContracts.API.Assistants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assistant/assistants"
        HTTP.Query.form(PineconeContracts.API.Assistants.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Assistants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "assistant/assistants"
        HTTP.Body.json(PineconeContracts.API.Assistants.Request.Create.self)
    }
}

extension PineconeContracts.API.Assistants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assistant/assistants"
        \.assistantName
    }
}

extension PineconeContracts.API.Assistants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "assistant/assistants"
        \.assistantName
        HTTP.Body.json(PineconeContracts.API.Assistants.Request.Update.self)
    }
}

extension PineconeContracts.API.Assistants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "assistant/assistants"
        \.assistantName
    }
}

extension PineconeContracts.API.Assistants {
    public enum Request {}
}

extension PineconeContracts.API.Assistants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var paginationToken: String?

        public init(limit: Int64? = nil, paginationToken: String? = nil) {
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Assistants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var instructions: String?
        public var metadata: JSON?
        public var region: String?

        public init(name: String, instructions: String? = nil, metadata: JSON? = nil, region: String? = nil) {
            self.name = name
            self.instructions = instructions
            self.metadata = metadata
            self.region = region
        }
    }
}

extension PineconeContracts.API.Assistants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var instructions: String?
        public var metadata: JSON?

        public init(instructions: String? = nil, metadata: JSON? = nil) {
            self.instructions = instructions
            self.metadata = metadata
        }
    }
}
