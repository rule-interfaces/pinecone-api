public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var byModel: [String: Pinecone.Nexus.ModelUsage]
        public var cacheReadTokens: Int64
        public var cacheWriteTokens: Int64

        public init(promptTokens: Int64, completionTokens: Int64, totalTokens: Int64, byModel: [String: Pinecone.Nexus.ModelUsage], cacheReadTokens: Int64, cacheWriteTokens: Int64) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.byModel = byModel
            self.cacheReadTokens = cacheReadTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}
