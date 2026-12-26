public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityOnDemandSpec: Hashable, Sendable, JSON.Coded {
        public var mode: String

        public init(mode: String) {
            self.mode = mode
        }
    }
}
