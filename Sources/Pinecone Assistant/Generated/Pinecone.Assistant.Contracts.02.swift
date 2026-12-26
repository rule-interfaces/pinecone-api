public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Assistant_Types

extension PineconeAssistantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(assistantName: String, _ query: PineconeAssistantContracts.API.Operations.Request.ListQuery) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationList
            func get(assistantName: String, operationId: String) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel
        }
    }
}

extension PineconeAssistantContracts.API.Operations: HTTP.Interface {}

extension PineconeAssistantContracts.API.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "operations"
        \.assistantName
        HTTP.Query.form(PineconeAssistantContracts.API.Operations.Request.ListQuery.self)
    }
}

extension PineconeAssistantContracts.API.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "operations"
        \.assistantName
        \.operationId
    }
}

extension PineconeAssistantContracts.API.Operations {
    public enum Request {}
}

extension PineconeAssistantContracts.API.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var operationType: String?
        public var status: String?
        public var limit: Int64?
        public var paginationToken: String?

        public init(operationType: String? = nil, status: String? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.operationType = operationType
            self.status = status
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}
