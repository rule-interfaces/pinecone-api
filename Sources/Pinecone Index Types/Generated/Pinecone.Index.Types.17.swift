public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentSearchFusion: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var rankConstant: Int64?
        public var window: Int32?
        public var clauses: [String: Pinecone.Index.DocumentSearchFusionClause]?
        public var includeScores: Bool?

        public init(type: String, rankConstant: Int64? = nil, window: Int32? = nil, clauses: [String: Pinecone.Index.DocumentSearchFusionClause]? = nil, includeScores: Bool? = nil) {
            self.type = type
            self.rankConstant = rankConstant
            self.window = window
            self.clauses = clauses
            self.includeScores = includeScores
        }
    }
}
