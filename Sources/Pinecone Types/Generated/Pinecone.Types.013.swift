public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchIndexDeploymentRequest: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32?
        public var podType: String?

        public init(replicas: Int32? = nil, podType: String? = nil) {
            self.replicas = replicas
            self.podType = podType
        }
    }
}
