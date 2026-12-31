public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizeInput: Hashable, Sendable, JSON.Coded {
        public var candidateQueries: [Pinecone.Nexus.CandidateQuery]?
        public var evalPassRateThreshold: Double?
        public var retrievalP90LatencyMs: Int64?
        public var optimizeTimeoutSeconds: Int64?
        public var maxToolTurns: Int64?
        public var maxIterations: Int64?
        public var models: [String]?

        public init(
            candidateQueries: [Pinecone.Nexus.CandidateQuery]? = nil,
            evalPassRateThreshold: Double? = nil,
            retrievalP90LatencyMs: Int64? = nil,
            optimizeTimeoutSeconds: Int64? = nil,
            maxToolTurns: Int64? = nil,
            maxIterations: Int64? = nil,
            models: [String]? = nil
        ) {
            self.candidateQueries = candidateQueries
            self.evalPassRateThreshold = evalPassRateThreshold
            self.retrievalP90LatencyMs = retrievalP90LatencyMs
            self.optimizeTimeoutSeconds = optimizeTimeoutSeconds
            self.maxToolTurns = maxToolTurns
            self.maxIterations = maxIterations
            self.models = models
        }
    }
}
