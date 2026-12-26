public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trace: Hashable, Sendable, JSON.Coded {
        public var steps: [Pinecone.Nexus.TraceStep]?
        public var rollup: Pinecone.Nexus.Trace.Rollup?

        public init(steps: [Pinecone.Nexus.TraceStep]? = nil, rollup: Pinecone.Nexus.Trace.Rollup? = nil) {
            self.steps = steps
            self.rollup = rollup
        }
    }
}

extension Pinecone.Nexus.Trace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollup: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var queryId: String?
        public var nSteps: Int64?
        public var nToolCalls: Int64?
        public var byCategory: [String: Int64]?
        public var totalHits: Int64?
        public var durationMs: Int64?
        public var cacheReadTokens: Int64?
        public var cacheWriteTokens: Int64?

        public init(
            type: String? = nil,
            queryId: String? = nil,
            nSteps: Int64? = nil,
            nToolCalls: Int64? = nil,
            byCategory: [String: Int64]? = nil,
            totalHits: Int64? = nil,
            durationMs: Int64? = nil,
            cacheReadTokens: Int64? = nil,
            cacheWriteTokens: Int64? = nil
        ) {
            self.type = type
            self.queryId = queryId
            self.nSteps = nSteps
            self.nToolCalls = nToolCalls
            self.byCategory = byCategory
            self.totalHits = totalHits
            self.durationMs = durationMs
            self.cacheReadTokens = cacheReadTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}
