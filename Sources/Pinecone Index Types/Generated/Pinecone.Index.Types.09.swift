public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchByMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var vectors: [String: Pinecone.Index.Vector]?
        public var namespace: String?
        public var usage: Pinecone.Index.Usage?
        public var pagination: Pinecone.Index.Pagination?

        public init(vectors: [String: Pinecone.Index.Vector]? = nil, namespace: String? = nil, usage: Pinecone.Index.Usage? = nil, pagination: Pinecone.Index.Pagination? = nil) {
            self.vectors = vectors
            self.namespace = namespace
            self.usage = usage
            self.pagination = pagination
        }
    }
}
