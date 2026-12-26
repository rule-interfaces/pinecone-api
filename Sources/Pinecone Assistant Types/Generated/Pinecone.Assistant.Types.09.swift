public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatModel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var finishReason: String?
        public var message: Pinecone.Assistant.MessageModel?
        public var model: String?
        public var citations: [Pinecone.Assistant.CitationModel]?
        public var usage: Pinecone.Assistant.UsageModel?
        public var contextSnippetCount: Int64?
        public var contentFilterResults: Pinecone.Assistant.ContentFilterResults?

        public init(
            id: String? = nil,
            finishReason: String? = nil,
            message: Pinecone.Assistant.MessageModel? = nil,
            model: String? = nil,
            citations: [Pinecone.Assistant.CitationModel]? = nil,
            usage: Pinecone.Assistant.UsageModel? = nil,
            contextSnippetCount: Int64? = nil,
            contentFilterResults: Pinecone.Assistant.ContentFilterResults? = nil
        ) {
            self.id = id
            self.finishReason = finishReason
            self.message = message
            self.model = model
            self.citations = citations
            self.usage = usage
            self.contextSnippetCount = contextSnippetCount
            self.contentFilterResults = contentFilterResults
        }
    }
}
