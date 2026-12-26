public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CandidateQuery: Hashable, Sendable, JSON.Coded {
        public var ask: String?
        public var answer: String?
        public var fallbackToChunks: Bool?
        public var latencyMs: Double?

        public init(ask: String? = nil, answer: String? = nil, fallbackToChunks: Bool? = nil, latencyMs: Double? = nil) {
            self.ask = ask
            self.answer = answer
            self.fallbackToChunks = fallbackToChunks
            self.latencyMs = latencyMs
        }
    }
}
