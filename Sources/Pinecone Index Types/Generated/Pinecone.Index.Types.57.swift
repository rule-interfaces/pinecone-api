public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchUsage: Hashable, Sendable, JSON.Coded {
        public var readUnits: Int32
        public var egressBytes: Int64?
        public var embedTotalTokens: Int32?
        public var rerankUnits: Int32?

        public init(readUnits: Int32, egressBytes: Int64? = nil, embedTotalTokens: Int32? = nil, rerankUnits: Int32? = nil) {
            self.readUnits = readUnits
            self.egressBytes = egressBytes
            self.embedTotalTokens = embedTotalTokens
            self.rerankUnits = rerankUnits
        }
    }
}
