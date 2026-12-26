public import Pinecone_Types

extension Pinecone.Path {
    public struct BackupSchedules: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var backupSchedules: Pinecone.Path.BackupSchedules { .init(contract: contract) }
}
