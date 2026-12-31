public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeamUsage: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var tier: String
        public var embedTokens: Int64
        public var rerankUnits: Int64

        public init(kind: String, tier: String, embedTokens: Int64, rerankUnits: Int64) {
            self.kind = kind
            self.tier = tier
            self.embedTokens = embedTokens
            self.rerankUnits = rerankUnits
        }
    }
}
