public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseValues: Hashable, Sendable, JSON.Coded {
        public var indices: [Int64]
        public var values: [Double]

        public init(indices: [Int64], values: [Double]) {
            self.indices = indices
            self.values = values
        }
    }
}
