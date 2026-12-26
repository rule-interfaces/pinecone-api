public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentSearchUsage: Hashable, Sendable, JSON.Coded {
        public var readUnits: Int32
        public var egressBytes: Int64?
        public var embedTotalTokens: Int32?
        public var embedMedia: [String: Int64]?
        public var modelTransferBytes: Int64?

        public init(readUnits: Int32, egressBytes: Int64? = nil, embedTotalTokens: Int32? = nil, embedMedia: [String: Int64]? = nil, modelTransferBytes: Int64? = nil) {
            self.readUnits = readUnits
            self.egressBytes = egressBytes
            self.embedTotalTokens = embedTotalTokens
            self.embedMedia = embedMedia
            self.modelTransferBytes = modelTransferBytes
        }
    }
}
