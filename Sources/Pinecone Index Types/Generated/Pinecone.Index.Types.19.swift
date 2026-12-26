public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var documents: [String: Pinecone.Index.FetchedDocumentRecord]
        public var namespace: String
        public var usage: Pinecone.Index.DocumentFetchUsage
        public var pagination: Pinecone.Index.Pagination?

        public init(documents: [String: Pinecone.Index.FetchedDocumentRecord], namespace: String, usage: Pinecone.Index.DocumentFetchUsage, pagination: Pinecone.Index.Pagination? = nil) {
            self.documents = documents
            self.namespace = namespace
            self.usage = usage
            self.pagination = pagination
        }
    }
}
