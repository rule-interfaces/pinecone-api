public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentsResult: Hashable, Sendable, JSON.Coded {
        public var documents: [Pinecone.Index.ListedDocumentRecord]
        public var namespace: String
        public var usage: Pinecone.Index.DocumentListUsage
        public var pagination: Pinecone.Index.Pagination?

        public init(documents: [Pinecone.Index.ListedDocumentRecord], namespace: String, usage: Pinecone.Index.DocumentListUsage, pagination: Pinecone.Index.Pagination? = nil) {
            self.documents = documents
            self.namespace = namespace
            self.usage = usage
            self.pagination = pagination
        }
    }
}
