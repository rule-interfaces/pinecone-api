public import Pinecone_Types

extension Pinecone.Path.Index {
    public struct Backups: Sendable {
        package let contract: PineconeContracts.API
        package let indexName: String
    }
}

extension Pinecone.Path.Index {
    public var backups: Pinecone.Path.Index.Backups { .init(contract: contract, indexName: indexName) }
}

extension Pinecone.Path.Index.Backups {
    public func list(includeDeleted: Bool? = nil, limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupList {
        try await self.contract.indexes.backups.list(
            indexName: self.indexName,
            PineconeContracts.API.Indexes.Backups.Request.ListQuery(includeDeleted: includeDeleted, limit: limit, paginationToken: paginationToken)
        )
    }

    public func create(name: String? = nil, description: String? = nil) async throws(Pinecone.Failure) -> Pinecone.BackupModel {
        try await self.contract.indexes.backups.create(indexName: self.indexName, PineconeContracts.API.Indexes.Backups.Request.Create(name: name, description: description))
    }
}
