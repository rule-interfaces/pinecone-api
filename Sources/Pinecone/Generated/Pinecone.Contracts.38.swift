public import Pinecone_Types

extension Pinecone.Path {
    public struct RestoreJobs: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var restoreJobs: Pinecone.Path.RestoreJobs { .init(contract: contract) }
}

extension Pinecone.Path.RestoreJobs {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.RestoreJobList {
        try await self.contract.restoreJobs.list(PineconeContracts.API.RestoreJobs.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }
}
