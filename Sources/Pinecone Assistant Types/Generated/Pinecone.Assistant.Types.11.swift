public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextModel: Hashable, Sendable, JSON.Coded {
        public var snippets: [Pinecone.Assistant.SnippetModel]
        public var usage: Pinecone.Assistant.UsageModel
        public var id: String?

        public init(snippets: [Pinecone.Assistant.SnippetModel], usage: Pinecone.Assistant.UsageModel, id: String? = nil) {
            self.snippets = snippets
            self.usage = usage
            self.id = id
        }
    }
}
