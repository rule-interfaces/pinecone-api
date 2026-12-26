public import Pinecone_Types

extension Pinecone.Path {
    public struct Model: Sendable {
        package let contract: PineconeContracts.API
        package let modelName: String
    }
}

extension Pinecone.Path {
    public func model(_ modelName: String) -> Pinecone.Path.Model { .init(contract: contract, modelName: modelName) }
}

extension Pinecone.Path.Model {
    public func get() async throws(Pinecone.Failure) -> Pinecone.ModelInfo { try await self.contract.models.get(modelName: self.modelName) }
}
