public import HTTP
public import HTTP_Router_Reply
public import Pinecone_Assistant_Types

extension Pinecone.Assistant.Path {
    public struct AssistantFile: Sendable {
        package let contract: PineconeAssistantContracts.API
        package let assistantName: String
        package let assistantFileId: String
    }
}

extension Pinecone.Assistant.Path {
    public func assistantFile(_ assistantName: String, _ assistantFileId: String) -> Pinecone.Assistant.Path.AssistantFile {
        .init(contract: contract, assistantName: assistantName, assistantFileId: assistantFileId)
    }
}

extension Pinecone.Assistant.Path.AssistantFile {
    public func get(includeUrl: String? = nil) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.AssistantFileModel {
        try await self.contract.files.get(assistantName: self.assistantName, assistantFileId: self.assistantFileId, PineconeAssistantContracts.API.Files.Request.GetQuery(includeUrl: includeUrl))
    }

    public func replace(
        _ query: PineconeAssistantContracts.API.Files.Request.ReplaceQuery,
        _ request: PineconeAssistantContracts.API.Files.Request.Replace
    ) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel {
        try await self.contract.files.replace(assistantName: self.assistantName, assistantFileId: self.assistantFileId, query, request).body
    }

    public func delete() async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel? {
        try await self.contract.files.delete(assistantName: self.assistantName, assistantFileId: self.assistantFileId).body
    }

    public func replaceReply(
        _ query: PineconeAssistantContracts.API.Files.Request.ReplaceQuery,
        _ request: PineconeAssistantContracts.API.Files.Request.Replace
    ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders, Pinecone.Assistant.OperationModel> {
        try await self.contract.files.replace(assistantName: self.assistantName, assistantFileId: self.assistantFileId, query, request)
    }

    public func deleteReply() async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.DeleteHeaders, Pinecone.Assistant.OperationModel?> {
        try await self.contract.files.delete(assistantName: self.assistantName, assistantFileId: self.assistantFileId)
    }
}
