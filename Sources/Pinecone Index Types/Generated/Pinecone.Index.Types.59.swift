public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchemaResponseField: Hashable, Sendable, JSON.Coded {
        public var filterable: Bool

        public init(filterable: Bool) {
            self.filterable = filterable
        }
    }
}
