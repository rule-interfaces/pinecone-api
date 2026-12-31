public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepCost: Hashable, Sendable, JSON.Coded {
        public var tokensIn: Int64?
        public var tokensOut: Int64?
        public var decideMs: Int64?
        public var executeMs: Int64?
        public var tokensInCached: Int64?
        public var tokensInCacheWrite: Int64?
        public var tokensInFresh: Int64?

        public init(
            tokensIn: Int64? = nil,
            tokensOut: Int64? = nil,
            decideMs: Int64? = nil,
            executeMs: Int64? = nil,
            tokensInCached: Int64? = nil,
            tokensInCacheWrite: Int64? = nil,
            tokensInFresh: Int64? = nil
        ) {
            self.tokensIn = tokensIn
            self.tokensOut = tokensOut
            self.decideMs = decideMs
            self.executeMs = executeMs
            self.tokensInCached = tokensInCached
            self.tokensInCacheWrite = tokensInCacheWrite
            self.tokensInFresh = tokensInFresh
        }
    }
}
