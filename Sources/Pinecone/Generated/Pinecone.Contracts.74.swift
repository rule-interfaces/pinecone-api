public import Pinecone_Types

extension Pinecone.Path {
    public struct Backup: Sendable {
        package let contract: PineconeContracts.API
        package let backupId: String
    }
}

extension Pinecone.Path {
    public func backup(_ backupId: String) -> Pinecone.Path.Backup { .init(contract: contract, backupId: backupId) }
}

extension Pinecone.Path.Backup {
    public func get() async throws(Pinecone.Failure) -> Pinecone.BackupModel { try await self.contract.backups.get(backupId: self.backupId) }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.backups.delete(backupId: self.backupId) }

    public func createIndex(
        name: String,
        tags: [String: String]? = nil,
        deletionProtection: String? = nil,
        readCapacity: Pinecone.ReadCapacity? = nil,
        deployment: Pinecone.RestoreDeploymentRequest? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.CreateIndexFromBackupResponse {
        try await self.contract.backups.createIndex(
            backupId: self.backupId,
            PineconeContracts.API.Backups.Request.CreateIndex(name: name, tags: tags, deletionProtection: deletionProtection, readCapacity: readCapacity, deployment: deployment)
        )
    }
}
