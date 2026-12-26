public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentWriteUsage: Hashable, Sendable, JSON.Coded {
        public var embedTotalTokens: Int32
        public var embedMedia: [String: Int64]?
        public var modelTransferBytes: Int64?

        public init(embedTotalTokens: Int32, embedMedia: [String: Int64]? = nil, modelTransferBytes: Int64? = nil) {
            self.embedTotalTokens = embedTotalTokens
            self.embedMedia = embedMedia
            self.modelTransferBytes = modelTransferBytes
        }
    }
}
