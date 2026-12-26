public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNamespacesResponse: Hashable, Sendable, JSON.Coded {
        public var namespaces: [Pinecone.Index.NamespaceDescription]?
        public var pagination: Pinecone.Index.Pagination?
        public var totalCount: Int32?

        public init(namespaces: [Pinecone.Index.NamespaceDescription]? = nil, pagination: Pinecone.Index.Pagination? = nil, totalCount: Int32? = nil) {
            self.namespaces = namespaces
            self.pagination = pagination
            self.totalCount = totalCount
        }
    }
}
