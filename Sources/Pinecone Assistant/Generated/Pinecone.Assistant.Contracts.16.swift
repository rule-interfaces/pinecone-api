public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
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

    public func replace(file: HTTP.Body.Multipart.File, multimodal: String? = nil, metadata: String? = nil) async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel {
        try await self.contract.files.replace(
            assistantName: self.assistantName,
            assistantFileId: self.assistantFileId,
            PineconeAssistantContracts.API.Files.Request.ReplaceQuery(multimodal: multimodal),
            PineconeAssistantContracts.API.Files.Request.Replace(file: file, metadata: metadata)
        ).body
    }

    public func delete() async throws(Pinecone.Assistant.Failure) -> Pinecone.Assistant.OperationModel? {
        try await self.contract.files.delete(assistantName: self.assistantName, assistantFileId: self.assistantFileId).body
    }

    public func replaceReply(
        file: HTTP.Body.Multipart.File,
        multimodal: String? = nil,
        metadata: String? = nil
    ) async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.ReplaceHeaders, Pinecone.Assistant.OperationModel> {
        try await self.contract.files.replace(
            assistantName: self.assistantName,
            assistantFileId: self.assistantFileId,
            PineconeAssistantContracts.API.Files.Request.ReplaceQuery(multimodal: multimodal),
            PineconeAssistantContracts.API.Files.Request.Replace(file: file, metadata: metadata)
        )
    }

    public func deleteReply() async throws(Pinecone.Assistant.Failure) -> HTTP.Reply.Message<PineconeAssistantContracts.API.Files.Reply.DeleteHeaders, Pinecone.Assistant.OperationModel?> {
        try await self.contract.files.delete(assistantName: self.assistantName, assistantFileId: self.assistantFileId)
    }
}
