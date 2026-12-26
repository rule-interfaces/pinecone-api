public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleQueryResults: Hashable, Sendable, JSON.Coded {
        public var matches: [Pinecone.Index.ScoredVector]?
        public var namespace: String?

        public init(matches: [Pinecone.Index.ScoredVector]? = nil, namespace: String? = nil) {
            self.matches = matches
            self.namespace = namespace
        }
    }
}
