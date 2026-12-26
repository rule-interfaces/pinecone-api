import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hit: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_score")
        public var score: Double
        public var fields: JSON

        public init(id: String, score: Double, fields: JSON) {
            self.id = id
            self.score = score
            self.fields = fields
        }
    }
}
