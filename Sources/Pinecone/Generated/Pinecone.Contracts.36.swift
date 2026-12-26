public import Pinecone_Types

extension Pinecone.Path {
    public struct Backups: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var backups: Pinecone.Path.Backups { .init(contract: contract) }
}

extension Pinecone.Path.Backups {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupList {
        try await self.contract.backups.list(PineconeContracts.API.Backups.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }
}
