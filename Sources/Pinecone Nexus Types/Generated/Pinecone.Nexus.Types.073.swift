public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryStepEvent: Hashable, Sendable, JSON.Coded {
        public var stepId: String
        public var status: String
        public var commentary: String
        public var type: String?
        public var queryId: String?
        public var fns: [String]?
        public var strategy: Pinecone.Nexus.StepStrategy?
        public var toolCalls: [Pinecone.Nexus.TraceCall]?
        public var code: Pinecone.Nexus.StepCode?
        public var traceTruncated: Pinecone.Nexus.StepTruncation?
        public var cost: Pinecone.Nexus.StepCost?
        public var inputTokens: Int64?
        public var outputTokens: Int64?
        public var totalTokens: Int64?
        public var cumInputTokens: Int64?
        public var cumOutputTokens: Int64?

        public init(
            stepId: String,
            status: String,
            commentary: String,
            type: String? = nil,
            queryId: String? = nil,
            fns: [String]? = nil,
            strategy: Pinecone.Nexus.StepStrategy? = nil,
            toolCalls: [Pinecone.Nexus.TraceCall]? = nil,
            code: Pinecone.Nexus.StepCode? = nil,
            traceTruncated: Pinecone.Nexus.StepTruncation? = nil,
            cost: Pinecone.Nexus.StepCost? = nil,
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            totalTokens: Int64? = nil,
            cumInputTokens: Int64? = nil,
            cumOutputTokens: Int64? = nil
        ) {
            self.stepId = stepId
            self.status = status
            self.commentary = commentary
            self.type = type
            self.queryId = queryId
            self.fns = fns
            self.strategy = strategy
            self.toolCalls = toolCalls
            self.code = code
            self.traceTruncated = traceTruncated
            self.cost = cost
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.cumInputTokens = cumInputTokens
            self.cumOutputTokens = cumOutputTokens
        }
    }
}
