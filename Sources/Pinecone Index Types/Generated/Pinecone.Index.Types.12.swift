import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vector: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: [Double]?
        @Named("sparseValues")
        public var sparseValues: Pinecone.Index.SparseValues?
        public var metadata: [String: JSON]?

        public init(id: String, values: [Double]? = nil, sparseValues: Pinecone.Index.SparseValues? = nil, metadata: [String: JSON]? = nil) {
            self.id = id
            self.values = values
            self.sparseValues = sparseValues
            self.metadata = metadata
        }
    }
}
