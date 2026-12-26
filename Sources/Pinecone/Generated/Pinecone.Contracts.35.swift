public import Pinecone_Types

extension Pinecone.Path.Indexes {
    public struct CreateForModel: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path.Indexes {
    public var createForModel: Pinecone.Path.Indexes.CreateForModel { .init(contract: contract) }
}

extension Pinecone.Path.Indexes.CreateForModel {
    public func create(
        name: String,
        cloud: String,
        region: String,
        embed: PineconeContracts.API.Indexes.CreateForModel.Request.Create.Embed,
        deletionProtection: String? = nil,
        tags: [String: String]? = nil,
        schema: Pinecone.MetadataSchema? = nil,
        readCapacity: Pinecone.ReadCapacity? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.IndexModel {
        try await self.contract.indexes.createForModel.create(
            PineconeContracts.API.Indexes.CreateForModel.Request.Create(
                name: name,
                cloud: cloud,
                region: region,
                embed: embed,
                deletionProtection: deletionProtection,
                tags: tags,
                schema: schema,
                readCapacity: readCapacity
            )
        )
    }
}
