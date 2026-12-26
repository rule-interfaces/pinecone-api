public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedding: Hashable, Sendable, JSON.Coded {
        public var vectorType: String
        public var values: [Double]?
        public var sparseValues: [Double]?
        public var sparseIndices: [Int64]?
        public var sparseTokens: [String]?

        public init(vectorType: String, values: [Double]? = nil, sparseValues: [Double]? = nil, sparseIndices: [Int64]? = nil, sparseTokens: [String]? = nil) {
            self.vectorType = vectorType
            self.values = values
            self.sparseValues = sparseValues
            self.sparseIndices = sparseIndices
            self.sparseTokens = sparseTokens
        }
    }
}
