public import Pinecone_Types

extension Pinecone.Path {
    public struct Index: Sendable {
        package let contract: PineconeContracts.API
        package let indexName: String
    }
}

extension Pinecone.Path {
    public func index(_ indexName: String) -> Pinecone.Path.Index { .init(contract: contract, indexName: indexName) }
}

extension Pinecone.Path.Index {
    public func get() async throws(Pinecone.Failure) -> Pinecone.IndexModel { try await self.contract.indexes.get(indexName: self.indexName) }

    public func update(
        deployment: Pinecone.PatchIndexDeploymentRequest? = nil,
        schema: Pinecone.PatchIndexSchema? = nil,
        readCapacity: Pinecone.ReadCapacityPatch? = nil,
        tags: [String: String]? = nil,
        deletionProtection: String? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.IndexModel {
        try await self.contract.indexes.update(
            indexName: self.indexName,
            PineconeContracts.API.Indexes.Request.Update(deployment: deployment, schema: schema, readCapacity: readCapacity, tags: tags, deletionProtection: deletionProtection)
        )
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.indexes.delete(indexName: self.indexName) }

    public func convert(
        name: String,
        schema: Pinecone.CreateIndexSchema,
        errorMode: Pinecone.ConversionErrorMode? = nil,
        tags: [String: String]? = nil,
        deletionProtection: String? = nil,
        readCapacity: Pinecone.ReadCapacity? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.ConvertIndexResult {
        try await self.contract.indexes.convert(
            indexName: self.indexName,
            PineconeContracts.API.Indexes.Request.Convert(name: name, schema: schema, errorMode: errorMode, tags: tags, deletionProtection: deletionProtection, readCapacity: readCapacity)
        )
    }
}
