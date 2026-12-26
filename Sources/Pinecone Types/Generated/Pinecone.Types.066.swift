public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByocDeployment: Hashable, Sendable, JSON.Coded {
        public let deploymentType: Pinecone.ByocDeployment.DeploymentType
        public var environment: String

        public init(environment: String) {
            self.environment = environment
            self.deploymentType = .byoc
        }

        private init(deploymentType: Pinecone.ByocDeployment.DeploymentType, environment: String) {
            self.deploymentType = deploymentType
            self.environment = environment
        }
    }
}

extension Pinecone.ByocDeployment.DeploymentType {
    public var description: String { rawValue }
}

extension Pinecone.ByocDeployment {
    public enum DeploymentType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case byoc
    }
}
