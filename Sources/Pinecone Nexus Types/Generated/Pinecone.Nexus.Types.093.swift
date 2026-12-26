public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackRunningOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var slug: String
        public var includeTraces: Bool?
        public var startedAt: String?
        public var sourcesTotal: Int64?
        public var knowledgeTotal: Int64?
        public var tracesTotal: Int64?
        public var bytesCollected: Int64?
        public var enriching: Bool?
        public var filesWritten: Int64?

        public init(
            state: String,
            slug: String,
            includeTraces: Bool? = nil,
            startedAt: String? = nil,
            sourcesTotal: Int64? = nil,
            knowledgeTotal: Int64? = nil,
            tracesTotal: Int64? = nil,
            bytesCollected: Int64? = nil,
            enriching: Bool? = nil,
            filesWritten: Int64? = nil
        ) {
            self.state = state
            self.slug = slug
            self.includeTraces = includeTraces
            self.startedAt = startedAt
            self.sourcesTotal = sourcesTotal
            self.knowledgeTotal = knowledgeTotal
            self.tracesTotal = tracesTotal
            self.bytesCollected = bytesCollected
            self.enriching = enriching
            self.filesWritten = filesWritten
        }
    }
}
