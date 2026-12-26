public import JSON
public import Pinecone_Types

extension Pinecone.Path {
    public struct Assistants: Sendable {
        package let contract: PineconeContracts.API
    }
}

extension Pinecone.Path {
    public var assistants: Pinecone.Path.Assistants { .init(contract: contract) }
}

extension Pinecone.Path.Assistants {
    public func list(limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Failure) -> Pinecone.ListAssistantsResult {
        try await self.contract.assistants.list(PineconeContracts.API.Assistants.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(name: String, instructions: String? = nil, metadata: JSON? = nil, region: String? = nil) async throws(Pinecone.Failure) -> Pinecone.AssistantModel {
        try await self.contract.assistants.create(PineconeContracts.API.Assistants.Request.Create(name: name, instructions: instructions, metadata: metadata, region: region))
    }
}
