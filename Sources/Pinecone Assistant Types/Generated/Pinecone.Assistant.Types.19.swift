public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentChunkModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var model: String
        public var delta: Pinecone.Assistant.ContentChunkModel.Delta
        public var contentFilterResults: Pinecone.Assistant.ContentFilterResults?

        public init(type: String, id: String, model: String, delta: Pinecone.Assistant.ContentChunkModel.Delta, contentFilterResults: Pinecone.Assistant.ContentFilterResults? = nil) {
            self.type = type
            self.id = id
            self.model = model
            self.delta = delta
            self.contentFilterResults = contentFilterResults
        }
    }
}

extension Pinecone.Assistant.ContentChunkModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
