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
public import Pinecone_Types

extension PineconeContracts.API.BackupSchedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(scheduleId: String, _ query: PineconeContracts.API.BackupSchedules.History.Request.ListQuery) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleHistoryList
        }
    }
}

extension PineconeContracts.API.BackupSchedules.History: HTTP.Interface {}

extension PineconeContracts.API.BackupSchedules.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backup-schedules"
        \.scheduleId
        "history"
        HTTP.Query.form(PineconeContracts.API.BackupSchedules.History.Request.ListQuery.self)
    }
}

extension PineconeContracts.API.BackupSchedules.History {
    public enum Request {}
}

extension PineconeContracts.API.BackupSchedules.History.Request {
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
