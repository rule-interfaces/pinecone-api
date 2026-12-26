public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuerySynthesis: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var queryId: String?
        public var status: String?
        public var tokensIn: Int64?
        public var tokensOut: Int64?
        public var ms: Int64?
        public var answerPreview: String?
        public var tokensInCached: Int64?
        public var tokensInCacheWrite: Int64?
        public var tokensInFresh: Int64?

        public init(
            type: String? = nil,
            queryId: String? = nil,
            status: String? = nil,
            tokensIn: Int64? = nil,
            tokensOut: Int64? = nil,
            ms: Int64? = nil,
            answerPreview: String? = nil,
            tokensInCached: Int64? = nil,
            tokensInCacheWrite: Int64? = nil,
            tokensInFresh: Int64? = nil
        ) {
            self.type = type
            self.queryId = queryId
            self.status = status
            self.tokensIn = tokensIn
            self.tokensOut = tokensOut
            self.ms = ms
            self.answerPreview = answerPreview
            self.tokensInCached = tokensInCached
            self.tokensInCacheWrite = tokensInCacheWrite
            self.tokensInFresh = tokensInFresh
        }
    }
}
