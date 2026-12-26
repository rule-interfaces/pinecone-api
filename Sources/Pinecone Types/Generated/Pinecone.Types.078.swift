public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankedDocument: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var score: Double
        public var document: JSON?

        public init(index: Int64, score: Double, document: JSON? = nil) {
            self.index = index
            self.score = score
            self.document = document
        }
    }
}
