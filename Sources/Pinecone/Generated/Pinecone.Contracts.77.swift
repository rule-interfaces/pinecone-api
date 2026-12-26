public import Pinecone_Types

extension Pinecone.Path {
    public struct RestoreJob: Sendable {
        package let contract: PineconeContracts.API
        package let jobId: String
    }
}

extension Pinecone.Path {
    public func restoreJob(_ jobId: String) -> Pinecone.Path.RestoreJob { .init(contract: contract, jobId: jobId) }
}

extension Pinecone.Path.RestoreJob {
    public func get() async throws(Pinecone.Failure) -> Pinecone.RestoreJobModel { try await self.contract.restoreJobs.get(jobId: self.jobId) }
}
