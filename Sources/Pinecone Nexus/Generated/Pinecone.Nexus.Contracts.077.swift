public import Pinecone_Nexus_Types

extension Pinecone.Nexus.Path.Context {
    public struct Import: Sendable {
        package let contract: PineconeNexusContracts.API
        package let slug: String
    }
}

extension Pinecone.Nexus.Path.Context {
    public var `import`: Pinecone.Nexus.Path.Context.Import { .init(contract: contract, slug: slug) }
}

extension Pinecone.Nexus.Path.Context.Import {
    public func callAsFunction(
        connectorId: String,
        folder: String? = nil,
        files: [String]? = nil,
        itemType: String? = nil,
        path: String? = nil
    ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse {
        try await self.contract.contexts.`import`(
            slug: self.slug,
            PineconeNexusContracts.API.Contexts.Import.RequestValues.CallAsFunction(connectorId: connectorId, folder: folder, files: files, itemType: itemType, path: path)
        )
    }
}
