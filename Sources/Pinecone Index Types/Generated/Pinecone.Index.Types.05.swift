import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexDescription: Hashable, Sendable, JSON.Coded {
        public var namespaces: [String: Pinecone.Index.NamespaceSummary]?
        public var dimension: Int64?
        @Named("indexFullness")
        public var indexFullness: Double?
        @Named("totalVectorCount")
        public var totalVectorCount: Int64?
        public var metric: String?
        @Named("vectorType")
        public var vectorType: String?
        @Named("memoryFullness")
        public var memoryFullness: Double?
        @Named("storageFullness")
        public var storageFullness: Double?

        public init(
            namespaces: [String: Pinecone.Index.NamespaceSummary]? = nil,
            dimension: Int64? = nil,
            indexFullness: Double? = nil,
            totalVectorCount: Int64? = nil,
            metric: String? = nil,
            vectorType: String? = nil,
            memoryFullness: Double? = nil,
            storageFullness: Double? = nil
        ) {
            self.namespaces = namespaces
            self.dimension = dimension
            self.indexFullness = indexFullness
            self.totalVectorCount = totalVectorCount
            self.metric = metric
            self.vectorType = vectorType
            self.memoryFullness = memoryFullness
            self.storageFullness = storageFullness
        }
    }
}
