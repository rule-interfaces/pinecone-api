public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexDeployment: Hashable, Sendable, JSON.Coded {
        public var deploymentType: String
        public var cloud: String?
        public var region: String?
        public var environment: String?
        public var replicas: Int32?
        public var shards: Int32?
        public var podType: String?

        public init(deploymentType: String, cloud: String? = nil, region: String? = nil, environment: String? = nil, replicas: Int32? = nil, shards: Int32? = nil, podType: String? = nil) {
            self.deploymentType = deploymentType
            self.cloud = cloud
            self.region = region
            self.environment = environment
            self.replicas = replicas
            self.shards = shards
            self.podType = podType
        }
    }
}
