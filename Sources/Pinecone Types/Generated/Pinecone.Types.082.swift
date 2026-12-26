public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityDedicatedConfig: Hashable, Sendable, JSON.Coded {
        public var nodeType: String
        public var shards: Int32
        public var scaling: String
        public var manual: Pinecone.ScalingConfigManual?
        public var auto: Pinecone.ScalingConfigAuto?

        public init(nodeType: String, shards: Int32, scaling: String, manual: Pinecone.ScalingConfigManual? = nil, auto: Pinecone.ScalingConfigAuto? = nil) {
            self.nodeType = nodeType
            self.shards = shards
            self.scaling = scaling
            self.manual = manual
            self.auto = auto
        }
    }
}
