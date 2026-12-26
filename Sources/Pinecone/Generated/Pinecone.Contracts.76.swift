public import Pinecone_Types

extension Pinecone.Path.BackupSchedule {
    public struct History: Sendable {
        package let contract: PineconeContracts.API
        package let scheduleId: String
    }
}

extension Pinecone.Path.BackupSchedule {
    public var history: Pinecone.Path.BackupSchedule.History { .init(contract: contract, scheduleId: scheduleId) }
}

extension Pinecone.Path.BackupSchedule.History {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleHistoryList {
        try await self.contract.backupSchedules.history.list(
            scheduleId: self.scheduleId,
            PineconeContracts.API.BackupSchedules.History.Request.ListQuery(limit: limit, paginationToken: paginationToken)
        )
    }
}
