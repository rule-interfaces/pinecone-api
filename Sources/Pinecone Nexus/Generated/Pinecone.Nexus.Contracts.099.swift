public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Task: Sendable {
        package let contract: PineconeNexusContracts.API
        package let id: String
    }
}

extension Pinecone.Nexus.Path {
    public func task(_ id: String) -> Pinecone.Nexus.Path.Task { .init(contract: contract, id: id) }
}

extension Pinecone.Nexus.Path.Task {
    public func get(stepsLimit: Int64? = nil) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskResponse {
        try await self.contract.tasks.get(id: self.id, PineconeNexusContracts.API.Tasks.Request.GetQuery(stepsLimit: stepsLimit))
    }

    public func delete(reason: String? = nil, target: String? = nil, pineconeApiKey: String? = nil, userToken: String? = nil) async throws(Pinecone.Nexus.Failure) {
        try await self.contract.tasks.delete(id: self.id, PineconeNexusContracts.API.Tasks.Request.Delete(reason: reason, target: target, pineconeApiKey: pineconeApiKey, userToken: userToken))
    }
}
