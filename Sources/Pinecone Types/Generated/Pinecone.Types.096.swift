public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalingConfigAutoResponse: Hashable, Sendable, JSON.Coded {
        public var minReplicas: Int32
        public var maxReplicas: Int32

        public init(minReplicas: Int32, maxReplicas: Int32) {
            self.minReplicas = minReplicas
            self.maxReplicas = maxReplicas
        }
    }
}
