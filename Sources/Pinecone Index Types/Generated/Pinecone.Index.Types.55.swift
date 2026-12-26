public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceIndexedFields: Hashable, Sendable, JSON.Coded {
        public var fields: [String]?

        public init(fields: [String]? = nil) {
            self.fields = fields
        }
    }
}
