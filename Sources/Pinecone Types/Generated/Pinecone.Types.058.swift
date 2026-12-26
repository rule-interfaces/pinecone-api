public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.IndexSchemaField]

        public init(fields: [String: Pinecone.IndexSchemaField]) {
            self.fields = fields
        }
    }
}
