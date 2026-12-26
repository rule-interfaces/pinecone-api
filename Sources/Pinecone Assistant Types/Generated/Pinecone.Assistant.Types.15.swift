public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceChunkModel: Hashable, Sendable, JSON.Coded {
        public var finishReason: String?
        public var index: Int64?
        public var delta: Pinecone.Assistant.ChoiceChunkModel.Delta?

        public init(finishReason: String? = nil, index: Int64? = nil, delta: Pinecone.Assistant.ChoiceChunkModel.Delta? = nil) {
            self.finishReason = finishReason
            self.index = index
            self.delta = delta
        }
    }
}

extension Pinecone.Assistant.ChoiceChunkModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?

        public init(role: String? = nil, content: String? = nil) {
            self.role = role
            self.content = content
        }
    }
}
