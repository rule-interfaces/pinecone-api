public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizeResultOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var bestScore: Double
        public var bestIteration: Int64
        public var bestLatencyOk: Bool
        public var totalIterations: Int64
        public var passRateThreshold: Double
        public var elapsedSeconds: Double
        public var usage: Pinecone.Nexus.ChatUsage
        public var models: [String: String]
        public var manifest: Pinecone.Nexus.Manifest
        public var changedLegs: [String]
        public var p90LatencyLimitMs: Double?
        public var unknownModels: [String]?

        public init(
            status: String,
            bestScore: Double,
            bestIteration: Int64,
            bestLatencyOk: Bool,
            totalIterations: Int64,
            passRateThreshold: Double,
            elapsedSeconds: Double,
            usage: Pinecone.Nexus.ChatUsage,
            models: [String: String],
            manifest: Pinecone.Nexus.Manifest,
            changedLegs: [String],
            p90LatencyLimitMs: Double? = nil,
            unknownModels: [String]? = nil
        ) {
            self.status = status
            self.bestScore = bestScore
            self.bestIteration = bestIteration
            self.bestLatencyOk = bestLatencyOk
            self.totalIterations = totalIterations
            self.passRateThreshold = passRateThreshold
            self.elapsedSeconds = elapsedSeconds
            self.usage = usage
            self.models = models
            self.manifest = manifest
            self.changedLegs = changedLegs
            self.p90LatencyLimitMs = p90LatencyLimitMs
            self.unknownModels = unknownModels
        }
    }
}
