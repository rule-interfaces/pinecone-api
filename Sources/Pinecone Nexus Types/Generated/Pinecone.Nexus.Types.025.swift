public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var sessionId: String
        public var created: Int64
        public var status: String
        public var input: [Pinecone.Nexus.Query.Input]
        public var output: [Pinecone.Nexus.Query.Output]
        public var citations: [Pinecone.Nexus.Citation]
        public var steps: [Pinecone.Nexus.QueryStep]
        public var usage: Pinecone.Nexus.Query.Usage
        public var runtimeMs: Int64
        public var model: String?
        public var error: String?
        public var previousQueryId: String?
        public var comparison: [Pinecone.Nexus.QueryComparisonMember]?
        public var feedback: Pinecone.Nexus.Query.Feedback?
        public var outputJson: JSON?
        public var maxSteps: Int64?
        public var thinkingLevel: String?
        public var rollup: Pinecone.Nexus.Query.Rollup?
        public var synthesis: Pinecone.Nexus.Query.Synthesis?
        public var traceRef: String?

        public init(
            id: String,
            object: String,
            sessionId: String,
            created: Int64,
            status: String,
            input: [Pinecone.Nexus.Query.Input],
            output: [Pinecone.Nexus.Query.Output],
            citations: [Pinecone.Nexus.Citation],
            steps: [Pinecone.Nexus.QueryStep],
            usage: Pinecone.Nexus.Query.Usage,
            runtimeMs: Int64,
            model: String? = nil,
            error: String? = nil,
            previousQueryId: String? = nil,
            comparison: [Pinecone.Nexus.QueryComparisonMember]? = nil,
            feedback: Pinecone.Nexus.Query.Feedback? = nil,
            outputJson: JSON? = nil,
            maxSteps: Int64? = nil,
            thinkingLevel: String? = nil,
            rollup: Pinecone.Nexus.Query.Rollup? = nil,
            synthesis: Pinecone.Nexus.Query.Synthesis? = nil,
            traceRef: String? = nil
        ) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.created = created
            self.status = status
            self.input = input
            self.output = output
            self.citations = citations
            self.steps = steps
            self.usage = usage
            self.runtimeMs = runtimeMs
            self.model = model
            self.error = error
            self.previousQueryId = previousQueryId
            self.comparison = comparison
            self.feedback = feedback
            self.outputJson = outputJson
            self.maxSteps = maxSteps
            self.thinkingLevel = thinkingLevel
            self.rollup = rollup
            self.synthesis = synthesis
            self.traceRef = traceRef
        }
    }
}

extension Pinecone.Nexus.Query.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Pinecone.Nexus.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var rating: String?
        public var comment: String?

        public init(rating: String? = nil, comment: String? = nil) {
            self.rating = rating
            self.comment = comment
        }
    }
}

extension Pinecone.Nexus.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Pinecone.Nexus.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [Pinecone.Nexus.Query.Output.Content]

        public init(role: String, content: [Pinecone.Nexus.Query.Output.Content]) {
            self.role = role
            self.content = content
        }
    }
}

extension Pinecone.Nexus.Query {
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

extension Pinecone.Nexus.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Synthesis: Hashable, Sendable, JSON.Coded {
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

extension Pinecone.Nexus.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64

        public init(inputTokens: Int64, outputTokens: Int64, totalTokens: Int64) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
        }
    }
}
