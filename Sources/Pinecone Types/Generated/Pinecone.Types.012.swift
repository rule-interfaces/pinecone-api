public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIndexSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.CreateIndexSchemaField]

        public init(fields: [String: Pinecone.CreateIndexSchemaField]) {
            self.fields = fields
        }
    }
}
