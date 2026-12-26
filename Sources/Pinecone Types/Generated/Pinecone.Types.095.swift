public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalingConfigManualResponse: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32

        public init(replicas: Int32) {
            self.replicas = replicas
        }
    }
}
