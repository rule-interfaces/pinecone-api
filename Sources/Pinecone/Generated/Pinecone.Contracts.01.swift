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

extension PineconeContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func list(indexName: String, _ query: PineconeContracts.API.Indexes.Backups.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.BackupList
            func create(indexName: String, _ request: PineconeContracts.API.Indexes.Backups.Request.Create) async throws(Pinecone.Failure) -> Pinecone.BackupModel
        }
    }
}

extension PineconeContracts.API.Indexes.Backups: HTTP.Interface {}

extension PineconeContracts.API.Indexes.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexName
        "backups"
        HTTP.Query.form(PineconeContracts.API.Indexes.Backups.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Indexes.Backups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexName
        "backups"
        HTTP.Body.json(PineconeContracts.API.Indexes.Backups.Request.Create.self)
    }
}

extension PineconeContracts.API.Indexes.Backups {
    public enum Request {}
}

extension PineconeContracts.API.Indexes.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?
        public var limit: Int64?
        @Named("paginationToken")
        public var paginationToken: String?

        public init(includeDeleted: Bool? = nil, limit: Int64? = nil, paginationToken: String? = nil) {
            self.includeDeleted = includeDeleted
            self.limit = limit
            self.paginationToken = paginationToken
        }
    }
}

extension PineconeContracts.API.Indexes.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?

        public init(name: String? = nil, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}
