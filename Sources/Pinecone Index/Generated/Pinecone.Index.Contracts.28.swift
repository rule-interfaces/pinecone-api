public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path {
    public struct DescribeIndexStats: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path {
    public var describeIndexStats: Pinecone.Index.Path.DescribeIndexStats { .init(contract: contract) }
}

extension Pinecone.Index.Path.DescribeIndexStats {
    public func get(filter: JSON? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.IndexDescription {
        try await self.contract.describeIndexStats.get(PineconeIndexContracts.API.DescribeIndexStats.Request.Get(filter: filter))
    }
}
