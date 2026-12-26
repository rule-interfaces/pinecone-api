public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRecordsResponse: Hashable, Sendable, JSON.Coded {
        public var result: Pinecone.Index.SearchRecordsResponse.Result
        public var usage: Pinecone.Index.SearchUsage
        public var namespace: String

        public init(result: Pinecone.Index.SearchRecordsResponse.Result, usage: Pinecone.Index.SearchUsage, namespace: String) {
            self.result = result
            self.usage = usage
            self.namespace = namespace
        }
    }
}

extension Pinecone.Index.SearchRecordsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var hits: [Pinecone.Index.Hit]

        public init(hits: [Pinecone.Index.Hit]) {
            self.hits = hits
        }
    }
}
