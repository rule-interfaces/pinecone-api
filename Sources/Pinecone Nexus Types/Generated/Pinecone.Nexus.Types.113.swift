public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var byModel: [String: Pinecone.Nexus.ModelUsage]
        public var embedByModel: [String: Pinecone.Nexus.SeamUsage]

        public init(promptTokens: Int64, completionTokens: Int64, totalTokens: Int64, byModel: [String: Pinecone.Nexus.ModelUsage], embedByModel: [String: Pinecone.Nexus.SeamUsage]) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.byModel = byModel
            self.embedByModel = embedByModel
        }
    }
}
