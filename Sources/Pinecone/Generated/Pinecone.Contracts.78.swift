public import Pinecone_Types

extension Pinecone.Path {
    public struct ConversionJob: Sendable {
        package let contract: PineconeContracts.API
        package let jobId: String
    }
}

extension Pinecone.Path {
    public func conversionJob(_ jobId: String) -> Pinecone.Path.ConversionJob { .init(contract: contract, jobId: jobId) }
}

extension Pinecone.Path.ConversionJob {
    public func get() async throws(Pinecone.Failure) -> Pinecone.ConversionJobModel { try await self.contract.conversionJobs.get(jobId: self.jobId) }

    public func cancel() async throws(Pinecone.Failure) -> Pinecone.ConversionJobModel { try await self.contract.conversionJobs.cancel(jobId: self.jobId) }
}
