public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionList: Hashable, Sendable, JSON.Coded {
        public var incompatibleCollections: [Pinecone.IncompatibleCollection]
        public var collections: [Pinecone.CollectionModel]?

        public init(incompatibleCollections: [Pinecone.IncompatibleCollection], collections: [Pinecone.CollectionModel]? = nil) {
            self.incompatibleCollections = incompatibleCollections
            self.collections = collections
        }
    }
}
