public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImportsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.Index.ImportModel]?
        public var pagination: Pinecone.Index.Pagination?

        public init(data: [Pinecone.Index.ImportModel]? = nil, pagination: Pinecone.Index.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}
