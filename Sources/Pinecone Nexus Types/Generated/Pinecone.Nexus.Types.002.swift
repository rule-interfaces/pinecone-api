public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityResponse: Hashable, Sendable, JSON.Coded {
        public var user: String
        public var projectId: String
        public var projectName: String?
        public var workspaceName: String?
        public var orgId: String?

        public init(user: String, projectId: String, projectName: String? = nil, workspaceName: String? = nil, orgId: String? = nil) {
            self.user = user
            self.projectId = projectId
            self.projectName = projectName
            self.workspaceName = workspaceName
            self.orgId = orgId
        }
    }
}
