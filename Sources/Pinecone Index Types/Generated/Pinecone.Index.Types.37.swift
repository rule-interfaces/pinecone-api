import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoredVector: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var score: Double?
        public var values: [Double]?
        @Named("sparseValues")
        public var sparseValues: Pinecone.Index.SparseValues?
        public var metadata: JSON?

        public init(id: String, score: Double? = nil, values: [Double]? = nil, sparseValues: Pinecone.Index.SparseValues? = nil, metadata: JSON? = nil) {
            self.id = id
            self.score = score
            self.values = values
            self.sparseValues = sparseValues
            self.metadata = metadata
        }
    }
}
