public import Pinecone_Types

extension Pinecone.Path.Index {
    public struct BackupSchedules: Sendable {
        package let contract: PineconeContracts.API
        package let indexName: String
    }
}

extension Pinecone.Path.Index {
    public var backupSchedules: Pinecone.Path.Index.BackupSchedules { .init(contract: contract, indexName: indexName) }
}

extension Pinecone.Path.Index.BackupSchedules {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleList {
        try await self.contract.indexes.backupSchedules.list(indexName: self.indexName, PineconeContracts.API.Indexes.BackupSchedules.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(
        name: String,
        schedule: Pinecone.BackupScheduleRequestSchedule,
        retention: Pinecone.BackupScheduleRetentionInput
    ) async throws(Pinecone.Failure) -> Pinecone.BackupScheduleResponse {
        try await self.contract.indexes.backupSchedules.create(
            indexName: self.indexName,
            PineconeContracts.API.Indexes.BackupSchedules.Request.Create(name: name, schedule: schedule, retention: retention)
        )
    }
}
