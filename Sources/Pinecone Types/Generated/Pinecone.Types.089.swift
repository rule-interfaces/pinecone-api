public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadCapacityDedicatedPatchConfig: Hashable, Sendable, JSON.Coded {
        public var nodeType: String?
        public var shards: Int32?
        public var scaling: String?
        public var manual: Pinecone.ScalingConfigManualPatch?
        public var auto: Pinecone.ScalingConfigAuto?

        public init(nodeType: String? = nil, shards: Int32? = nil, scaling: String? = nil, manual: Pinecone.ScalingConfigManualPatch? = nil, auto: Pinecone.ScalingConfigAuto? = nil) {
            self.nodeType = nodeType
            self.shards = shards
            self.scaling = scaling
            self.manual = manual
            self.auto = auto
        }
    }
}
