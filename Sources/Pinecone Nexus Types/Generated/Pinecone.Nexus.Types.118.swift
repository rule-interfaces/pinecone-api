public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelUsage: Hashable, Sendable, JSON.Coded {
        public var tier: String
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var cacheReadTokens: Int64
        public var cacheWriteTokens: Int64
        public var totalTokens: Int64

        public init(tier: String, promptTokens: Int64, completionTokens: Int64, cacheReadTokens: Int64, cacheWriteTokens: Int64, totalTokens: Int64) {
            self.tier = tier
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.cacheReadTokens = cacheReadTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.totalTokens = totalTokens
        }
    }
}
