public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCounts: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64

        public init(promptTokens: Int64, completionTokens: Int64, totalTokens: Int64) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
        }
    }
}
