public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkingConfig: Hashable, Sendable, JSON.Coded {
        public var strategy: String?
        public var targetSize: Int64?
        public var overlap: Int64?
        public var respectSections: Bool?

        public init(strategy: String? = nil, targetSize: Int64? = nil, overlap: Int64? = nil, respectSections: Bool? = nil) {
            self.strategy = strategy
            self.targetSize = targetSize
            self.overlap = overlap
            self.respectSections = respectSections
        }
    }
}
