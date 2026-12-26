public import Pinecone_Types

extension Pinecone.Path {
    public struct ConversionJobs: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var conversionJobs: Pinecone.Path.ConversionJobs { .init(contract: contract) }
}

extension Pinecone.Path.ConversionJobs {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.ConversionJobList {
        try await self.contract.conversionJobs.list(PineconeContracts.API.ConversionJobs.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }
}
