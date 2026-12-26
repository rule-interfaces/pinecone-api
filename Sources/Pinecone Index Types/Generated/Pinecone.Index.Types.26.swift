public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceDescription: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var recordCount: String
        public var sizeBytes: String
        public var schema: Pinecone.Index.MetadataSchemaResponse?
        public var indexedFields: Pinecone.Index.NamespaceIndexedFields?

        public init(name: String, recordCount: String, sizeBytes: String, schema: Pinecone.Index.MetadataSchemaResponse? = nil, indexedFields: Pinecone.Index.NamespaceIndexedFields? = nil) {
            self.name = name
            self.recordCount = recordCount
            self.sizeBytes = sizeBytes
            self.schema = schema
            self.indexedFields = indexedFields
        }
    }
}
