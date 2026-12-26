public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentSearchClauseScore: Hashable, Sendable, JSON.Coded {
        public var rank: Int32
        public var score: Double?

        public init(rank: Int32, score: Double? = nil) {
            self.rank = rank
            self.score = score
        }
    }
}
