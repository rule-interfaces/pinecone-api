public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityDedicatedSpec: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var dedicated: Pinecone.ReadCapacityDedicatedConfig

        public init(mode: String, dedicated: Pinecone.ReadCapacityDedicatedConfig) {
            self.mode = mode
            self.dedicated = dedicated
        }
    }
}
