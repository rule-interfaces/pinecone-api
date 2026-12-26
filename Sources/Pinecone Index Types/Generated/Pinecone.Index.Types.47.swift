public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentSearchFusionClause: Hashable, Sendable, JSON.Coded {
        public var weight: Double?
        public var window: Int32?

        public init(weight: Double? = nil, window: Int32? = nil) {
            self.weight = weight
            self.window = window
        }
    }
}
