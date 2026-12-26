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
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PineconeContracts.API.Backups.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.BackupList
            func get(backupId: String) async throws(Pinecone.Failure) -> Pinecone.BackupModel
            func delete(backupId: String) async throws(Pinecone.Failure)
            func createIndex(backupId: String, _ request: PineconeContracts.API.Backups.Request.CreateIndex) async throws(Pinecone.Failure) -> Pinecone.CreateIndexFromBackupResponse
        }
    }
}

extension PineconeContracts.API.Backups: HTTP.Interface {}

extension PineconeContracts.API.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backups"
        HTTP.Query.form(PineconeContracts.API.Backups.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backups"
        \.backupId
    }
}

extension PineconeContracts.API.Backups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backups"
        \.backupId
    }
}

extension PineconeContracts.API.Backups.CreateIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backups"
        \.backupId
        "create-index"
        HTTP.Body.json(PineconeContracts.API.Backups.Request.CreateIndex.self)
    }
}

extension PineconeContracts.API.Backups {
    public enum Request {}
}

extension PineconeContracts.API.Backups.Request {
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

extension PineconeContracts.API.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIndex: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tags: [String: String]?
        public var deletionProtection: String?
        public var readCapacity: Pinecone.ReadCapacity?
        public var deployment: Pinecone.RestoreDeploymentRequest?

        public init(name: String, tags: [String: String]? = nil, deletionProtection: String? = nil, readCapacity: Pinecone.ReadCapacity? = nil, deployment: Pinecone.RestoreDeploymentRequest? = nil) {
            self.name = name
            self.tags = tags
            self.deletionProtection = deletionProtection
            self.readCapacity = readCapacity
            self.deployment = deployment
        }
    }
}
