public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageModel: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64?
        public var completionTokens: Int64?
        public var totalTokens: Int64?

        public init(promptTokens: Int64? = nil, completionTokens: Int64? = nil, totalTokens: Int64? = nil) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
        }
    }
}
