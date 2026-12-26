public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateInput: Hashable, Sendable, JSON.Coded {
        public var trigger: String
        public var force: Bool
        public var scope: String
        public var batchSize: Int64?
        public var models: [String]?
        public var legs: [String]?
        public var artifactsReset: Bool?
        public var skipCorpusAggregation: Bool?
        public var claimedVersion: Int64?

        public init(
            trigger: String,
            force: Bool,
            scope: String,
            batchSize: Int64? = nil,
            models: [String]? = nil,
            legs: [String]? = nil,
            artifactsReset: Bool? = nil,
            skipCorpusAggregation: Bool? = nil,
            claimedVersion: Int64? = nil
        ) {
            self.trigger = trigger
            self.force = force
            self.scope = scope
            self.batchSize = batchSize
            self.models = models
            self.legs = legs
            self.artifactsReset = artifactsReset
            self.skipCorpusAggregation = skipCorpusAggregation
            self.claimedVersion = claimedVersion
        }
    }
}
