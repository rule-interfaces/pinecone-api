public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexList: Hashable, Sendable, JSON.Coded {
        public var incompatibleIndexes: [Pinecone.IncompatibleIndex]
        public var indexes: [Pinecone.IndexModel]?

        public init(incompatibleIndexes: [Pinecone.IncompatibleIndex], indexes: [Pinecone.IndexModel]? = nil) {
            self.incompatibleIndexes = incompatibleIndexes
            self.indexes = indexes
        }
    }
}
