public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String
        public var environment: String
        public var size: Int64?
        public var dimension: Int32?
        public var vectorCount: Int32?

        public init(name: String, status: String, environment: String, size: Int64? = nil, dimension: Int32? = nil, vectorCount: Int32? = nil) {
            self.name = name
            self.status = status
            self.environment = environment
            self.size = size
            self.dimension = dimension
            self.vectorCount = vectorCount
        }
    }
}
