public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityDedicatedPatchSpec: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var dedicated: Pinecone.ReadCapacityDedicatedPatchConfig

        public init(mode: String, dedicated: Pinecone.ReadCapacityDedicatedPatchConfig) {
            self.mode = mode
            self.dedicated = dedicated
        }
    }
}
