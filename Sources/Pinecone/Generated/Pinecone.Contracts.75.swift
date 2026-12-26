public import Pinecone_Types

extension Pinecone.Path {
    public struct BackupSchedule: Sendable {
        package let contract: PineconeContracts.API
        package let scheduleId: String
    }
}

extension Pinecone.Path {
    public func backupSchedule(_ scheduleId: String) -> Pinecone.Path.BackupSchedule { .init(contract: contract, scheduleId: scheduleId) }
}

extension Pinecone.Path.BackupSchedule {
    public func get() async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse { try await self.contract.backupSchedules.get(scheduleId: self.scheduleId) }

    public func update(frequency: String? = nil, retention: Pinecone.BackupScheduleRetentionInput? = nil, enabled: Bool? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse {
        try await self.contract.backupSchedules.update(scheduleId: self.scheduleId, PineconeContracts.API.BackupSchedules.Request.Update(frequency: frequency, retention: retention, enabled: enabled))
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.backupSchedules.delete(scheduleId: self.scheduleId) }
}
