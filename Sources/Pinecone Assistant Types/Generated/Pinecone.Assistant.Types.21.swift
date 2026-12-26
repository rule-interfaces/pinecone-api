public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEndModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var model: String
        public var finishReason: String
        public var usage: Pinecone.Assistant.UsageModel?
        public var contentFilterResults: Pinecone.Assistant.ContentFilterResults?

        public init(type: String, id: String, model: String, finishReason: String, usage: Pinecone.Assistant.UsageModel? = nil, contentFilterResults: Pinecone.Assistant.ContentFilterResults? = nil) {
            self.type = type
            self.id = id
            self.model = model
            self.finishReason = finishReason
            self.usage = usage
            self.contentFilterResults = contentFilterResults
        }
    }
}
