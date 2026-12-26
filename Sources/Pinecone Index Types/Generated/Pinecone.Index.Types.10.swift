public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponse: Hashable, Sendable, JSON.Coded {
        public var vectors: [Pinecone.Index.ListItem]?
        public var pagination: Pinecone.Index.Pagination?
        public var namespace: String?
        public var usage: Pinecone.Index.Usage?

        public init(vectors: [Pinecone.Index.ListItem]? = nil, pagination: Pinecone.Index.Pagination? = nil, namespace: String? = nil, usage: Pinecone.Index.Usage? = nil) {
            self.vectors = vectors
            self.pagination = pagination
            self.namespace = namespace
            self.usage = usage
        }
    }
}
