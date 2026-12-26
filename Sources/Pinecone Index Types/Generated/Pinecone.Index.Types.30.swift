public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRecordsVector: Hashable, Sendable, JSON.Coded {
        public var values: [Double]?
        public var sparseValues: [Double]?
        public var sparseIndices: [Int64]?

        public init(values: [Double]? = nil, sparseValues: [Double]? = nil, sparseIndices: [Int64]? = nil) {
            self.values = values
            self.sparseValues = sparseValues
            self.sparseIndices = sparseIndices
        }
    }
}
