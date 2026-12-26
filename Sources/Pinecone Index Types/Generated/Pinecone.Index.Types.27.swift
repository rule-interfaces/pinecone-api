public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNamespaceAliasesResult: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int32
        public var namespaceAliases: [Pinecone.Index.NamespaceAliasDescription]?
        public var pagination: Pinecone.Index.Pagination?

        public init(totalCount: Int32, namespaceAliases: [Pinecone.Index.NamespaceAliasDescription]? = nil, pagination: Pinecone.Index.Pagination? = nil) {
            self.totalCount = totalCount
            self.namespaceAliases = namespaceAliases
            self.pagination = pagination
        }
    }
}
