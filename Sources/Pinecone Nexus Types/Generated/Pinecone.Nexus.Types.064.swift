public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunksConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var embeddingModel: String?
        public var chunking: Pinecone.Nexus.ChunkingConfig?
        public var keyword: Pinecone.Nexus.ChunksConfig.Keyword?

        public init(enabled: Bool? = nil, embeddingModel: String? = nil, chunking: Pinecone.Nexus.ChunkingConfig? = nil, keyword: Pinecone.Nexus.ChunksConfig.Keyword? = nil) {
            self.enabled = enabled
            self.embeddingModel = embeddingModel
            self.chunking = chunking
            self.keyword = keyword
        }
    }
}

extension Pinecone.Nexus.ChunksConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keyword: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
