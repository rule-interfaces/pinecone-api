public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path {
    public struct Tasks: Sendable {
        package let contract: PineconeNexusContracts.API
    }
}

extension Pinecone.Nexus.Path {
    public var tasks: Pinecone.Nexus.Path.Tasks { .init(contract: contract) }
}

extension Pinecone.Nexus.Path.Tasks {
    public func list(
        workflow: String? = nil,
        state: String? = nil,
        context: String? = nil,
        q: String? = nil,
        limit: Int64? = nil,
        page: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskList {
        try await self.contract.tasks.list(PineconeNexusContracts.API.Tasks.Request.ListQuery(workflow: workflow, state: state, context: context, q: q, limit: limit, page: page, offset: offset))
    }
}
