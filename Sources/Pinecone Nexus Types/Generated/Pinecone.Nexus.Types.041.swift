public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizeManifest: Hashable, Sendable, JSON.Coded {
        public var schedule: String?
        public var latencyThresholdMs: Int64?
        public var minGroupSize: Int64?
        public var evalPassRateThreshold: Double?
        public var maxIterations: Int64?

        public init(schedule: String? = nil, latencyThresholdMs: Int64? = nil, minGroupSize: Int64? = nil, evalPassRateThreshold: Double? = nil, maxIterations: Int64? = nil) {
            self.schedule = schedule
            self.latencyThresholdMs = latencyThresholdMs
            self.minGroupSize = minGroupSize
            self.evalPassRateThreshold = evalPassRateThreshold
            self.maxIterations = maxIterations
        }
    }
}
