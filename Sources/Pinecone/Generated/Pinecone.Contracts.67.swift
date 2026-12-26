public import Pinecone_Types

extension Pinecone.Path {
    public struct Models: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var models: Pinecone.Path.Models { .init(contract: contract) }
}

extension Pinecone.Path.Models {
    public func list(type: String? = nil, vectorType: String? = nil, modality: String? = nil) async throws(Pinecone.Failure) -> Pinecone.ModelInfoList {
        try await self.contract.models.list(PineconeContracts.API.Models.Request.ListQuery(type: type, vectorType: vectorType, modality: modality))
    }
}
