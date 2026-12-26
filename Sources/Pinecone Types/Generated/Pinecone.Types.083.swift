public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityDedicatedConfigResponse: Hashable, Sendable, JSON.Coded {
        public var nodeType: String
        public var scaling: String
        public var shards: Int32?
        public var manual: Pinecone.ScalingConfigManualResponse?
        public var auto: Pinecone.ScalingConfigAutoResponse?

        public init(nodeType: String, scaling: String, shards: Int32? = nil, manual: Pinecone.ScalingConfigManualResponse? = nil, auto: Pinecone.ScalingConfigAutoResponse? = nil) {
            self.nodeType = nodeType
            self.scaling = scaling
            self.shards = shards
            self.manual = manual
            self.auto = auto
        }
    }
}
