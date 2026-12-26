public import JSON
public import Pinecone_Index_Types

extension Pinecone.Index.Path.Bulk.Imports {
    public struct Item: Sendable {
        package let contract: PineconeIndexContracts.API
        package let id: String
    }
}

extension Pinecone.Index.Path.Bulk.Imports {
    public func callAsFunction(_ id: String) -> Pinecone.Index.Path.Bulk.Imports.Item { .init(contract: contract, id: id) }
}

extension Pinecone.Index.Path.Bulk.Imports.Item {
    public func get() async throws(Pinecone.Index.Failure) -> Pinecone.Index.ImportModel { try await self.contract.bulk.imports.get(id: self.id) }

    public func delete() async throws(Pinecone.Index.Failure) -> JSON { try await self.contract.bulk.imports.delete(id: self.id) }
}
