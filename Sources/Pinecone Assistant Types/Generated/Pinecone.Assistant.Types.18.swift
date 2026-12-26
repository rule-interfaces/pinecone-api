public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageStartModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var model: String
        public var role: String
        public var contextSnippetCount: Int64?
        public var contentFilterResults: Pinecone.Assistant.ContentFilterResults?

        public init(type: String, id: String, model: String, role: String, contextSnippetCount: Int64? = nil, contentFilterResults: Pinecone.Assistant.ContentFilterResults? = nil) {
            self.type = type
            self.id = id
            self.model = model
            self.role = role
            self.contextSnippetCount = contextSnippetCount
            self.contentFilterResults = contentFilterResults
        }
    }
}
