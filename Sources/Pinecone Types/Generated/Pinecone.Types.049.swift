public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddingsList: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var vectorType: String
        public var data: [Pinecone.Embedding]
        public var usage: Pinecone.EmbeddingsList.Usage

        public init(model: String, vectorType: String, data: [Pinecone.Embedding], usage: Pinecone.EmbeddingsList.Usage) {
            self.model = model
            self.vectorType = vectorType
            self.data = data
            self.usage = usage
        }
    }
}

extension Pinecone.EmbeddingsList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var totalTokens: Int32

        public init(totalTokens: Int32) {
            self.totalTokens = totalTokens
        }
    }
}
