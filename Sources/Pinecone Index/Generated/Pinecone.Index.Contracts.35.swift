public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Vectors {
    public struct Update: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Vectors {
    public var update: Pinecone.Index.Path.Vectors.Update { .init(contract: contract) }
}

extension Pinecone.Index.Path.Vectors.Update {
    public func create(
        id: String? = nil,
        values: [Double]? = nil,
        sparseValues: Pinecone.Index.SparseValues? = nil,
        setMetadata: [String: JSON]? = nil,
        namespace: String? = nil,
        filter: JSON? = nil,
        dryRun: Bool? = nil
    ) async throws(Pinecone.Index.Failure) -> Pinecone.Index.UpdateResponse {
        try await self.contract.vectors.update.create(
            PineconeIndexContracts.API.Vectors.Update.Request.Create(id: id, values: values, sparseValues: sparseValues, setMetadata: setMetadata, namespace: namespace, filter: filter, dryRun: dryRun)
        )
    }
}
