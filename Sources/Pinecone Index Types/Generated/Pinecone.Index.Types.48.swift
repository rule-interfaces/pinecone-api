import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentSearchMatch: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_score")
        public var score: Double?
        @Named("_clauses")
        public var clauses: [Pinecone.Index.DocumentSearchClauseScore?]?
        @Rest
        public var additional: [String: JSON]

        public init(id: String, score: Double? = nil, clauses: [Pinecone.Index.DocumentSearchClauseScore?]? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.score = score
            self.clauses = clauses
            self.additional = additional
        }
    }
}
