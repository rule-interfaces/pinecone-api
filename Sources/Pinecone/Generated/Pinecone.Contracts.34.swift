public import Pinecone_Types

extension Pinecone.Path {
    public struct Indexes: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var indexes: Pinecone.Path.Indexes { .init(contract: contract) }
}

extension Pinecone.Path.Indexes {
    public func list() async throws(Pinecone.Failure) -> Pinecone.IndexList { try await self.contract.indexes.list() }

    public func create(
        schema: Pinecone.CreateIndexSchema,
        name: String? = nil,
        deployment: Pinecone.IndexDeploymentRequest? = nil,
        cmekId: String? = nil,
        readCapacity: Pinecone.ReadCapacity? = nil,
        tags: [String: String]? = nil,
        deletionProtection: String? = nil
    ) async throws(Pinecone.Failure) -> Pinecone.IndexModel {
        try await self.contract.indexes.create(
            PineconeContracts.API.Indexes.Request.Create(
                schema: schema,
                name: name,
                deployment: deployment,
                cmekId: cmekId,
                readCapacity: readCapacity,
                tags: tags,
                deletionProtection: deletionProtection
            )
        )
    }
}
