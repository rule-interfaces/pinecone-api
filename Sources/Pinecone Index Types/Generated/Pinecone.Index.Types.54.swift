public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchemaResponse: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.Index.MetadataSchemaResponseField]

        public init(fields: [String: Pinecone.Index.MetadataSchemaResponseField]) {
            self.fields = fields
        }
    }
}
