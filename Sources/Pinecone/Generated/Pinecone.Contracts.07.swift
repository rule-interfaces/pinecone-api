public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BackupSchedules: BackupSchedules.Interface, Sendable {
        public protocol Interface {
            var history: PineconeContracts.API.BackupSchedules.History { get }
            func get(scheduleId: String) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse
            func update(scheduleId: String, _ request: PineconeContracts.API.BackupSchedules.Request.Update) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse
            func delete(scheduleId: String) async throws(Pinecone.Failure)
        }
    }
}

extension PineconeContracts.API.BackupSchedules: HTTP.Interface {}

extension PineconeContracts.API.BackupSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backup-schedules"
        \.scheduleId
    }
}

extension PineconeContracts.API.BackupSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backup-schedules"
        \.scheduleId
        HTTP.Body.json(PineconeContracts.API.BackupSchedules.Request.Update.self)
    }
}

extension PineconeContracts.API.BackupSchedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backup-schedules"
        \.scheduleId
    }
}

extension PineconeContracts.API.BackupSchedules {
    public enum Request {}
}

extension PineconeContracts.API.BackupSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var frequency: String?
        public var retention: Pinecone.BackupScheduleRetentionInput?
        public var enabled: Bool?

        public init(frequency: String? = nil, retention: Pinecone.BackupScheduleRetentionInput? = nil, enabled: Bool? = nil) {
            self.frequency = frequency
            self.retention = retention
            self.enabled = enabled
        }
    }
}
