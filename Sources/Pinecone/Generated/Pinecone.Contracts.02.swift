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
    public struct BackupSchedules: BackupSchedules.Interface, Sendable {
        public protocol Interface {
            func list(indexName: String, _ query: PineconeContracts.API.Indexes.BackupSchedules.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleList
            func create(indexName: String, _ request: PineconeContracts.API.Indexes.BackupSchedules.Request.Create) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse
        }
    }
}

extension PineconeContracts.API.Indexes.BackupSchedules: HTTP.Interface {}

extension PineconeContracts.API.Indexes.BackupSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexName
        "backup-schedules"
        HTTP.Query.form(PineconeContracts.API.Indexes.BackupSchedules.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.Indexes.BackupSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexName
        "backup-schedules"
        HTTP.Body.json(PineconeContracts.API.Indexes.BackupSchedules.Request.Create.self)
    }
}

extension PineconeContracts.API.Indexes.BackupSchedules {
    public enum Request {}
}

extension PineconeContracts.API.Indexes.BackupSchedules.Request {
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

extension PineconeContracts.API.Indexes.BackupSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schedule: Pinecone.BackupScheduleRequestSchedule
        public var retention: Pinecone.BackupScheduleRetentionInput

        public init(name: String, schedule: Pinecone.BackupScheduleRequestSchedule, retention: Pinecone.BackupScheduleRetentionInput) {
            self.name = name
            self.schedule = schedule
            self.retention = retention
        }
    }
}
