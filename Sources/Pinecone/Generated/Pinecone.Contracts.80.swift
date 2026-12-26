public import JSON
public import Pinecone_Types

extension Pinecone.Path {
    public struct Assistant: Sendable {
        package let contract: PineconeContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Path {
    public func assistant(_ assistantName: String) -> Pinecone.Path.Assistant { .init(contract: contract, assistantName: assistantName) }
}

extension Pinecone.Path.Assistant {
    public func get() async throws(Pinecone.Failure) -> Pinecone.AssistantModel { try await self.contract.assistants.get(assistantName: self.assistantName) }

    public func update(instructions: String? = nil, metadata: JSON? = nil) async throws(Pinecone.Failure) -> Pinecone.UpdateAssistantResult {
        try await self.contract.assistants.update(assistantName: self.assistantName, PineconeContracts.API.Assistants.Request.Update(instructions: instructions, metadata: metadata))
    }

    public func delete() async throws(Pinecone.Failure) { try await self.contract.assistants.delete(assistantName: self.assistantName) }
}
