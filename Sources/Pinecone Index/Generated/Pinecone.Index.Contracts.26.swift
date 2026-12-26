public import Pinecone_Index_Types

extension Pinecone.Index.Path.Bulk {
    public struct Imports: Sendable {
        package let contract: PineconeIndexContracts.API
    }
}

extension Pinecone.Index.Path.Bulk {
    public var imports: Pinecone.Index.Path.Bulk.Imports { .init(contract: contract) }
}

extension Pinecone.Index.Path.Bulk.Imports {
    public func list(limit: Int32? = nil, paginationToken: String? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.ListImportsResponse {
        try await self.contract.bulk.imports.list(PineconeIndexContracts.API.Bulk.Imports.Request.ListQuery(limit: limit, paginationToken: paginationToken))
    }

    public func create(uri: String, integrationId: String? = nil, errorMode: Pinecone.Index.ImportErrorMode? = nil) async throws(Pinecone.Index.Failure) -> Pinecone.Index.StartImportResponse {
        try await self.contract.bulk.imports.create(PineconeIndexContracts.API.Bulk.Imports.Request.Create(uri: uri, integrationId: integrationId, errorMode: errorMode))
    }
}
