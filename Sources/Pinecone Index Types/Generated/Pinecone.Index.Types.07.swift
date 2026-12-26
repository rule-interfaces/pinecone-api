public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Pinecone.Index.SingleQueryResults]?
        public var matches: [Pinecone.Index.ScoredVector]?
        public var namespace: String?
        public var usage: Pinecone.Index.Usage?

        public init(results: [Pinecone.Index.SingleQueryResults]? = nil, matches: [Pinecone.Index.ScoredVector]? = nil, namespace: String? = nil, usage: Pinecone.Index.Usage? = nil) {
            self.results = results
            self.matches = matches
            self.namespace = namespace
            self.usage = usage
        }
    }
}
