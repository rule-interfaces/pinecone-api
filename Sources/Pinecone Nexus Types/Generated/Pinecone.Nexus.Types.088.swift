public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTurnCompletedOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var queryId: String
        public var answer: String
        public var citations: [String]
        public var latencyMs: Int64
        public var outputJson: JSON?
        public var unknownModels: [String]?

        public init(status: String, queryId: String, answer: String, citations: [String], latencyMs: Int64, outputJson: JSON? = nil, unknownModels: [String]? = nil) {
            self.status = status
            self.queryId = queryId
            self.answer = answer
            self.citations = citations
            self.latencyMs = latencyMs
            self.outputJson = outputJson
            self.unknownModels = unknownModels
        }
    }
}
