public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDeployment: Hashable, Sendable, JSON.Coded {
        public let deploymentType: Pinecone.ManagedDeployment.DeploymentType
        public var cloud: String
        public var region: String
        public var environment: String?

        public init(cloud: String, region: String, environment: String? = nil) {
            self.cloud = cloud
            self.region = region
            self.environment = environment
            self.deploymentType = .managed
        }

        private init(deploymentType: Pinecone.ManagedDeployment.DeploymentType, cloud: String, region: String, environment: String?) {
            self.deploymentType = deploymentType
            self.cloud = cloud
            self.region = region
            self.environment = environment
        }
    }
}

extension Pinecone.ManagedDeployment.DeploymentType {
    public var description: String { rawValue }
}

extension Pinecone.ManagedDeployment {
    public enum DeploymentType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managed
    }
}
