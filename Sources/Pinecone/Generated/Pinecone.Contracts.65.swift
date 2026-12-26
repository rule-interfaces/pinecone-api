public import JSON
public import Pinecone_Types

extension Pinecone.Path {
    public struct Embed: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var embed: Pinecone.Path.Embed { .init(contract: contract) }
}

extension Pinecone.Path.Embed {
    public func create(model: String, inputs: [PineconeContracts.API.EmbedValue.Request.Create.Inputs], parameters: JSON? = nil) async throws(Pinecone.Failure) -> Pinecone.EmbeddingsList {
        try await self.contract.embedValue.create(PineconeContracts.API.EmbedValue.Request.Create(model: model, inputs: inputs, parameters: parameters))
    }
}
