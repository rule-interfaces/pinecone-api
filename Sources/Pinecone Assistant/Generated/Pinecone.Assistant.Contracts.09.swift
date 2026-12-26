public import HTTP
public import HTTP_Router_Reply
public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path.Files {
    public struct Item: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
    }
}

extension Pinecone.Assistant.Path.Files {
    public func callAsFunction(_ assistantName: String) -> Pinecone.Assistant.Path.Files.Item { .init(contract: contract, assistantName: assistantName) }
}

extension Pinecone.Assistant.Path.Files.Item {
    public func list(filter: String? = nil, limit: Int64? = nil, paginationToken: String? = nil) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.ListFilesResult {
        try await self.contract.files.list(assistantName: self.assistantName, PineconeAssistantContracts.API.Files.Request.ListQuery(filter: filter, limit: limit, paginationToken: paginationToken))
    }

    public func upload(
        _ query: PineconeAssistantContracts.API.Files.Request.UploadQuery,
        _ request: PineconeAssistantContracts.API.Files.Request.Upload
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel {
        try await self.contract.files.upload(assistantName: self.assistantName, query, request).body
    }

    public func uploadReply(
        _ query: PineconeAssistantContracts.API.Files.Request.UploadQuery,
        _ request: PineconeAssistantContracts.API.Files.Request.Upload
    ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.UploadHeaders, Pinecone.Assistant.OperationModel> {
        try await self.contract.files.upload(assistantName: self.assistantName, query, request)
    }
}
